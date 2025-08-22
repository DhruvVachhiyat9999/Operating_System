#include "types.h"
#include "user.h"

int main() {
    int ticks = uptime();
    printf(1, "System uptime: %d ticks\n", ticks);
    exit();
}
