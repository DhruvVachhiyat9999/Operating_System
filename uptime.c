#include "types.h"
#include "stat.h"
#include "user.h"

int
main(int argc, char *argv[])
{
    int ticks;
    ticks = uptime();
    printf(1, "Uptime: %d ticks\n", ticks);
    exit();
}
