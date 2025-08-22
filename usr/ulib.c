/* ulib.c - user-space helper functions */
#include "types.h"
#include "stat.h"
#include "user.h"

/* string library */

char*
strcpy(char *s, char *t)
{
  char *os = s;
  while((*s++ = *t++) != 0)
    ;
  return os;
}

int
strcmp(const char *p, const char *q)
{
  while(*p && *p == *q) {
    p++;
    q++;
  }
  return (uchar) *p - (uchar) *q;
}

char*
strncpy(char *s, char *t, int n)
{
  char *os = s;
  while(n-- > 0 && (*s++ = *t++) != 0)
    ;
  return os;
}

void*
memset(void *dst, int c, unsigned int n)
{
  char *cdst = dst;
  while(n-- > 0)
    *cdst++ = c;
  return dst;
}

char*
strchr(const char *s, char c)
{
  for(; *s; s++)
    if(*s == c)
      return (char*)s;
  return 0;
}

int
atoi(const char *s)
{
  int n = 0;
  int sign = 1;
  for(; *s == ' ' || *s == '\t'; s++)
    ;
  if(*s == '-') {
    sign = -1;
    s++;
  }
  for(; *s >= '0' && *s <= '9'; s++){
    n = n*10 + (*s - '0');
  }
  return sign * n;
}

/* memory routines */

//void*
//malloc(unsigned int n)
//{
//  char *p = sbrk(n);
//  if ((int)p == -1)
//    return 0;
//  return p;
//}

/* free does nothing in simple xv6 libc */
//void
//free(void *ptr)
//{
//  (void)ptr;
//}

/* string length */
int
strlen(char *s)
{
  int n;
  for(n = 0; s[n]; n++)
    ;
  return n;
}

/* memmove: handles overlapping memory areas */
void*
memmove(void *vdst, void *vsrc, int n)
{
  char *dst = vdst;
  char *src = vsrc;
  if(src < dst){
    src += n;
    dst += n;
    while(n-- > 0)
      *--dst = *--src;
  } else {
    while(n-- > 0)
      *dst++ = *src++;
  }
  return vdst;
}

/* stat wrapper that opens file, calls fstat, closes file */
int
stat(char *n, struct stat *st)
{
  int fd;
  fd = open(n, 0);
  if(fd < 0)
    return -1;
  int r = fstat(fd, st);
  close(fd);
  return r;
}
