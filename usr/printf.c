#include "types.h"
#include "stat.h"
#include "user.h"

/* Simple printf for xv6-like userland.
 * Signature matches user.h:
 *   int printf(int fd, const char *fmt, ...);
 *
 * Returns number of characters written.
 */

/* file-scope counter for characters printed during a single printf call */
static int print_cnt;

/* write one character and increment count */
static void
putc(int fd, char c)
{
    write(fd, &c, 1);
    print_cnt++;
}

static void
printint(int fd, int xx, int base, int sgn)
{
    static char digits[] = "0123456789ABCDEF";
    char buf[16];
    int i, neg;
    uint x;

    neg = 0;
    if(sgn && xx < 0){
        neg = 1;
        /* handle INT_MIN safely by casting to unsigned */
        x = (uint)(-(xx + 1)) + 1;
    } else {
        x = (uint) xx;
    }

    i = 0;
    do{
        buf[i++] = digits[x % base];
    }while((x /= base) != 0);
    if(neg)
        buf[i++] = '-';

    while(--i >= 0)
        putc(fd, buf[i]);
}

/* Print to the given fd. Only understands %d, %x, %p, %s, %c, and %%.
 * Matches prototype in user.h:
 *    int printf(int fd, const char *fmt, ...);
 */
int
printf(int fd, const char *fmt, ...)
{
    const char *s;
    int c, i, state;
    uint *ap;

    /* reset the counter for this printf invocation */
    print_cnt = 0;

    state = 0;
    /* compute pointer to first vararg (old-school va handling used in xv6) */
    ap = (uint*)(void*)&fmt + 1;
    for(i = 0; fmt[i]; i++){
        c = fmt[i] & 0xff;
        if(state == 0){
            if(c == '%'){
                state = '%';
            } else {
                putc(fd, c);
            }
        } else if(state == '%'){
            if(c == 'd'){
                printint(fd, *ap, 10, 1);
                ap++;
            } else if(c == 'x' || c == 'p'){
                printint(fd, *ap, 16, 0);
                ap++;
            } else if(c == 's'){
                s = (const char*)*ap;
                ap++;
                if(s == 0)
                    s = "(null)";
                while(*s != 0){
                    putc(fd, *s);
                    s++;
                }
            } else if(c == 'c'){
                putc(fd, (char)*ap);
                ap++;
            } else if(c == '%'){
                putc(fd, c);
            } else {
                /* Unknown % sequence. Print it literally to draw attention. */
                putc(fd, '%');
                putc(fd, c);
            }
            state = 0;
        }
    }

    /* return number of characters written */
    return print_cnt;
}

