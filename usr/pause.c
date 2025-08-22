#include "types.h"
#include "stat.h"
#include "user.h"

int
main(int argc, char *argv[])
{
    if (argc < 2) {
        printf(2, "Not entered seconds!!! \n Usage: pause <seconds>\n");
        exit();
    }

    int secs = atoi(argv[1]);
    if (secs < 0) {
        printf(2, "pause: invalid time '%s'\n", argv[1]);
        exit();
    }
    int ticks_total=secs*10;
    sleep(ticks_total);
    exit();
}
