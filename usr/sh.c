// Shell.

#include "types.h"
#include "user.h"
#include "fcntl.h"
#include "stat.h"
#include "fs.h"
// Parsed command representation
#define EXEC  1
#define REDIR 2
#define PIPE  3
#define LIST  4
#define BACK  5
// prompt used by shell: "$ " (2 chars)
#define PROMPT_LEN 2
#define MAXARGS 10

struct cmd {
    int type;
};

struct execcmd {
    int type;
    char *argv[MAXARGS];
    char *eargv[MAXARGS];
};

struct redircmd {
    int type;
    struct cmd *cmd;
    char *file;
    char *efile;
    int mode;
    int fd;
};

struct pipecmd {
    int type;
    struct cmd *left;
    struct cmd *right;
};

struct listcmd {
    int type;
    struct cmd *left;
    struct cmd *right;
};

struct backcmd {
    int type;
    struct cmd *cmd;
};

int fork1(void);  // Fork but panics on failure.
void panic(char*);
struct cmd *parsecmd(char*);

// Execute cmd.  Never returns.
void
__attribute__((noreturn))
runcmd(struct cmd *cmd)
{
    int p[2];
    struct backcmd *bcmd;
    struct execcmd *ecmd;
    struct listcmd *lcmd;
    struct pipecmd *pcmd;
    struct redircmd *rcmd;
    
    if(cmd == 0)
        exit();
    
    switch(cmd->type){
        default:
            panic("runcmd");
            
        case EXEC:
            ecmd = (struct execcmd*)cmd;
            if(ecmd->argv[0] == 0)
                exit();
            exec(ecmd->argv[0], ecmd->argv);
            printf(2, "exec %s failed\n", ecmd->argv[0]);
            break;
            
        case REDIR:
            rcmd = (struct redircmd*)cmd;
            close(rcmd->fd);
            if(open(rcmd->file, rcmd->mode) < 0){
                printf(2, "open %s failed\n", rcmd->file);
                exit();
            }
            runcmd(rcmd->cmd);
            break;
            
        case LIST:
            lcmd = (struct listcmd*)cmd;
            if(fork1() == 0)
                runcmd(lcmd->left);
	    if(fork1() == 0)
                runcmd(lcmd->right);
            wait();
	    wait();
	    break;
            
        case PIPE:
            pcmd = (struct pipecmd*)cmd;
            if(pipe(p) < 0)
                panic("pipe");
            if(fork1() == 0){
                close(1);
                dup(p[1]);
                close(p[0]);
                close(p[1]);
                runcmd(pcmd->left);
            }
            if(fork1() == 0){
                close(0);
                dup(p[0]);
                close(p[0]);
                close(p[1]);
                runcmd(pcmd->right);
            }
            close(p[0]);
            close(p[1]);
            wait();
            wait();
            break;
            
        case BACK:
            bcmd = (struct backcmd*)cmd;
            if(fork1() == 0)
                runcmd(bcmd->cmd);
            break;
    }
    exit();
}

//START//
// ---- helpers used by getcmd() ----
//#include "stat.h"
//#include "fs.h"   // DIRSIZ, struct dirent

// prompt used by shell: "$ " (2 chars)
// #define PROMPT_LEN 2

// erase N characters visually on screen
static void
backspace_n(int n) {
  while(n-- > 0) printf(1, "\b \b");
}

// return 1 if token[0..toklen-1] is a prefix of name
static int
is_prefix_n(const char *token, int toklen, const char *name) {
  int i;
  for (i = 0; i < toklen; i++) {
    if (token[i] != name[i]) return 0;
  }
  return 1;
}

// longest common prefix among names[0..cnt-1], starting from index 'pref'
static int
lcp_beyond(char names[][DIRSIZ+1], int cnt, int pref) {
  if (cnt == 0) return pref;
  int l = pref;
  for (;;) {
    char ch = 0;
    int k;
    for (k = 0; k < cnt; k++) {
      char c = names[k][l];
      if (c == 0) return l;        // one name ended
      if (k == 0) ch = c;
      else if (c != ch) return l;  // mismatch
    }
    l++;
    if (l >= DIRSIZ) return l;
  }
}

// print names in simple columns (width <= 16)
static void
print_columns(char names[][DIRSIZ+1], int cnt) {
  int w = 0;
  for (int i = 0; i < cnt; i++) {
    int len = strlen(names[i]);
    if (len > w) w = len;
  }
  if (w < 1) w = 1;
  if (w > 16) w = 16;
  int cols = 80 / (w + 2);
  if (cols < 1) cols = 1;

  for (int i = 0; i < cnt; i++) {
    printf(1, "%s", names[i]);
    int pad = w - strlen(names[i]) + 2;
    for (int p = 0; p < pad; p++) printf(1, " ");
    if ((i + 1) % cols == 0) printf(1, "\n");
  }
  if (cnt % cols != 0) printf(1, "\n");
}

// core tab completion: modifies buf and *pi (current length)
static void
do_tab_completion(char *buf, int *pi, int nbuf) {
  int i = *pi;

  // The kernel often echoes a tab as several spaces. Erase that visual echo
  // before we print completions. We assume the prompt "$ " (PROMPT_LEN).
  int tab_spaces = 8 - ((PROMPT_LEN + i) & 7);
  if (tab_spaces == 0) tab_spaces = 8;
  backspace_n(tab_spaces);

  // find token start (after last space/tab)
  int start = i - 1;
  while (start >= 0 && buf[start] != ' ' && buf[start] != '\t') start--;
  start++;
  int toklen = i - start;
  if (toklen < 0) toklen = 0;
  if (toklen > DIRSIZ - 1) toklen = DIRSIZ - 1;

  char token[DIRSIZ + 1];
  memmove(token, buf + start, toklen);
  token[toklen] = 0;

  // collect matches from current directory "."
  enum { MAXMATCH = 128 };
  char matches[MAXMATCH][DIRSIZ + 1];
  int m = 0;

  int fd = open(".", 0);
  if (fd < 0) {
    printf(1, "\a");
    return;
  }

  struct dirent de;
  while (read(fd, &de, sizeof(de)) == sizeof(de)) {
    if (de.inum == 0) continue;
    char name[DIRSIZ + 1];
    int k;
    for (k = 0; k < DIRSIZ && de.name[k]; k++) name[k] = de.name[k];
    name[k] = 0;

    if (toklen == 0 || is_prefix_n(token, toklen, name)) {
      if (m < MAXMATCH) {
        int nlen = strlen(name);
        if (nlen > DIRSIZ) nlen = DIRSIZ;
        memmove(matches[m], name, nlen);
        matches[m][nlen] = 0;
        m++;
      }
    }
  }
  close(fd);

  if (m == 0) {
    // no matches -> bell
    printf(1, "\a");
    return;
  }

  if (m == 1) {
    // unique match: erase old token and print full name + space
    if (toklen > 0) backspace_n(toklen);

    // print match and trailing space
    printf(1, "%s", matches[0]);
    if (start + (int)strlen(matches[0]) + 1 < nbuf) printf(1, " ");

    // update buffer
    int nlen = strlen(matches[0]);
    if (start + nlen + 1 >= nbuf) { // not enough room for trailing space
      if (start + nlen >= nbuf) nlen = nbuf - start - 1;
    }
    memmove(buf + start, matches[0], nlen);
    i = start + nlen;
    if (i < nbuf - 1) { buf[i++] = ' '; buf[i] = 0; }
    else { buf[i] = 0; }
  } else {
    // multiple matches: extend to longest common prefix, then list
    int l = lcp_beyond(matches, m, toklen);
    if (l > toklen) {
      int extra = l - toklen;
      for (int k = 0; k < extra && i < nbuf - 1; k++) {
        char ch = matches[0][toklen + k];
        buf[i++] = ch;
        buf[i] = 0;
        printf(1, "%c", ch);
      }
    }
    // printf(1, "\n");
    print_columns(matches, m);
    // reprint prompt and current buffer so user can continue typing
    printf(2, "$ ");
    printf(1, "%s", buf);
  }

  *pi = i;
}

// ---- full getcmd() to paste into sh.c (replaces old getcmd) ----
int
getcmd(char *buf, int nbuf)
{
  // print prompt
  printf(1, "$ ");

  // clear buffer
  for (int z = 0; z < nbuf; z++) buf[z] = 0;

  int i = 0;
  for (;;) {
    char c;
    int n = read(0, &c, 1);
    if (n < 1) return -1;

    if (c == '\n' || c == '\r') {
      buf[i] = 0;
      printf(1, "\n");
      return 0;
    }

    else if (c == '\t') {
      // TAB -> complete or list immediately
      do_tab_completion(buf, &i, nbuf);
      // stay in input loop
    }

    else if (c == 0x7f || c == '\b') { // backspace
      if (i > 0) {
        i--;
        buf[i] = 0;
        // erase one char visually
        printf(1, "\b \b");
      }
    }

    else if (c == 0x15) { // Ctrl-U -> clear line
      while (i > 0) {
        i--;
        buf[i] = 0;
        printf(1, "\b \b");
      }
    }

    else {
      // normal character
      if (i < nbuf - 1) {
        buf[i++] = c;
        buf[i] = 0;
        // echo typed character (since kernel no longer does)
        printf(1, "%c", c);
      }
    }
  }
}

int
main(void)
{
    static char buf[100];
    int fd;
    
    // Assumes three file descriptors open.
    while((fd = open("console", O_RDWR)) >= 0){
        if(fd >= 3){
            close(fd);
            break;
        }
    }
    
    // Read and run input commands.
    while(getcmd(buf, sizeof(buf)) >= 0){
        if(buf[0] == 'c' && buf[1] == 'd' && buf[2] == ' '){
            // Clumsy but will have to do for now.
            // Chdir has no effect on the parent if run in the child.
            buf[strlen(buf)-1] = 0;  // chop \n
            if(chdir(buf+3) < 0)
                printf(2, "cannot cd %s\n", buf+3);
            continue;
        }
        if(fork1() == 0)
            runcmd(parsecmd(buf));
        wait();
    }
    exit();
}

void
panic(char *s)
{
    printf(2, "%s\n", s);
    exit();
}

int
fork1(void)
{
    int pid;
    
    pid = fork();
    if(pid == -1)
        panic("fork");
    return pid;
}

//PAGEBREAK!
// Constructors

struct cmd*
execcmd(void)
{
    struct execcmd *cmd;
    
    cmd = malloc(sizeof(*cmd));
    memset(cmd, 0, sizeof(*cmd));
    cmd->type = EXEC;
    return (struct cmd*)cmd;
}

struct cmd*
redircmd(struct cmd *subcmd, char *file, char *efile, int mode, int fd)
{
    struct redircmd *cmd;
    
    cmd = malloc(sizeof(*cmd));
    memset(cmd, 0, sizeof(*cmd));
    cmd->type = REDIR;
    cmd->cmd = subcmd;
    cmd->file = file;
    cmd->efile = efile;
    cmd->mode = mode;
    cmd->fd = fd;
    return (struct cmd*)cmd;
}

struct cmd*
pipecmd(struct cmd *left, struct cmd *right)
{
    struct pipecmd *cmd;
    
    cmd = malloc(sizeof(*cmd));
    memset(cmd, 0, sizeof(*cmd));
    cmd->type = PIPE;
    cmd->left = left;
    cmd->right = right;
    return (struct cmd*)cmd;
}

struct cmd*
listcmd(struct cmd *left, struct cmd *right)
{
    struct listcmd *cmd;
    
    cmd = malloc(sizeof(*cmd));
    memset(cmd, 0, sizeof(*cmd));
    cmd->type = LIST;
    cmd->left = left;
    cmd->right = right;
    return (struct cmd*)cmd;
}

struct cmd*
backcmd(struct cmd *subcmd)
{
    struct backcmd *cmd;
    
    cmd = malloc(sizeof(*cmd));
    memset(cmd, 0, sizeof(*cmd));
    cmd->type = BACK;
    cmd->cmd = subcmd;
    return (struct cmd*)cmd;
}
//PAGEBREAK!
// Parsing

char whitespace[] = " \t\r\n\v";
char symbols[] = "<|>&;()";

int
gettoken(char **ps, char *es, char **q, char **eq)
{
    char *s;
    int ret;
    
    s = *ps;
    while(s < es && strchr(whitespace, *s))
        s++;
    if(q)
        *q = s;
    ret = *s;
    switch(*s){
        case 0:
            break;
        case '|':
        case '(':
        case ')':
        case ';':
        case '&':
        case '<':
            s++;
            break;
        case '>':
            s++;
            if(*s == '>'){
                ret = '+';
                s++;
            }
            break;
        default:
            ret = 'a';
            while(s < es && !strchr(whitespace, *s) && !strchr(symbols, *s))
                s++;
            break;
    }
    if(eq)
        *eq = s;
    
    while(s < es && strchr(whitespace, *s))
        s++;
    *ps = s;
    return ret;
}

int
peek(char **ps, char *es, char *toks)
{
    char *s;
    
    s = *ps;
    while(s < es && strchr(whitespace, *s))
        s++;
    *ps = s;
    return *s && strchr(toks, *s);
}

struct cmd *parseline(char**, char*);
struct cmd *parsepipe(char**, char*);
struct cmd *parseexec(char**, char*);
struct cmd *nulterminate(struct cmd*);

struct cmd*
parsecmd(char *s)
{
    char *es;
    struct cmd *cmd;
    
    es = s + strlen(s);
    cmd = parseline(&s, es);
    peek(&s, es, "");
    if(s != es){
        printf(2, "leftovers: %s\n", s);
        panic("syntax");
    }
    nulterminate(cmd);
    return cmd;
}

struct cmd*
parseline(char **ps, char *es)
{
    struct cmd *cmd;
    
    cmd = parsepipe(ps, es);
    while(peek(ps, es, "&")){
        gettoken(ps, es, 0, 0);
        cmd = backcmd(cmd);
    }
    if(peek(ps, es, ";")){
        gettoken(ps, es, 0, 0);
        cmd = listcmd(cmd, parseline(ps, es));
    }
    return cmd;
}

struct cmd*
parsepipe(char **ps, char *es)
{
    struct cmd *cmd;
    
    cmd = parseexec(ps, es);
    if(peek(ps, es, "|")){
        gettoken(ps, es, 0, 0);
        cmd = pipecmd(cmd, parsepipe(ps, es));
    }
    return cmd;
}

struct cmd*
parseredirs(struct cmd *cmd, char **ps, char *es)
{
    int tok;
    char *q, *eq;
    
    while(peek(ps, es, "<>")){
        tok = gettoken(ps, es, 0, 0);
        if(gettoken(ps, es, &q, &eq) != 'a')
            panic("missing file for redirection");
        switch(tok){
            case '<':
                cmd = redircmd(cmd, q, eq, O_RDONLY, 0);
                break;
            case '>':
                cmd = redircmd(cmd, q, eq, O_WRONLY|O_CREATE, 1);
                break;
            case '+':  // >>
                cmd = redircmd(cmd, q, eq, O_WRONLY|O_CREATE, 1);
                break;
        }
    }
    return cmd;
}

struct cmd*
parseblock(char **ps, char *es)
{
    struct cmd *cmd;
    
    if(!peek(ps, es, "("))
        panic("parseblock");
    gettoken(ps, es, 0, 0);
    cmd = parseline(ps, es);
    if(!peek(ps, es, ")"))
        panic("syntax - missing )");
    gettoken(ps, es, 0, 0);
    cmd = parseredirs(cmd, ps, es);
    return cmd;
}

struct cmd*
parseexec(char **ps, char *es)
{
    char *q, *eq;
    int tok, argc;
    struct execcmd *cmd;
    struct cmd *ret;
    
    if(peek(ps, es, "("))
        return parseblock(ps, es);
    
    ret = execcmd();
    cmd = (struct execcmd*)ret;
    
    argc = 0;
    ret = parseredirs(ret, ps, es);
    while(!peek(ps, es, "|)&;")){
        if((tok=gettoken(ps, es, &q, &eq)) == 0)
            break;
        if(tok != 'a')
            panic("syntax");
        cmd->argv[argc] = q;
        cmd->eargv[argc] = eq;
        argc++;
        if(argc >= MAXARGS)
            panic("too many args");
        ret = parseredirs(ret, ps, es);
    }
    cmd->argv[argc] = 0;
    cmd->eargv[argc] = 0;
    return ret;
}

// NUL-terminate all the counted strings.
struct cmd*
nulterminate(struct cmd *cmd)
{
    int i;
    struct backcmd *bcmd;
    struct execcmd *ecmd;
    struct listcmd *lcmd;
    struct pipecmd *pcmd;
    struct redircmd *rcmd;
    
    if(cmd == 0)
        return 0;
    
    switch(cmd->type){
        case EXEC:
            ecmd = (struct execcmd*)cmd;
            for(i=0; ecmd->argv[i]; i++)
                *ecmd->eargv[i] = 0;
            break;
            
        case REDIR:
            rcmd = (struct redircmd*)cmd;
            nulterminate(rcmd->cmd);
            *rcmd->efile = 0;
            break;
            
        case PIPE:
            pcmd = (struct pipecmd*)cmd;
            nulterminate(pcmd->left);
            nulterminate(pcmd->right);
            break;
            
        case LIST:
            lcmd = (struct listcmd*)cmd;
            nulterminate(lcmd->left);
            nulterminate(lcmd->right);
            break;
            
        case BACK:
            bcmd = (struct backcmd*)cmd;
            nulterminate(bcmd->cmd);
            break;
    }
    return cmd;
}
