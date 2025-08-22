#ifndef SPINLOCK_H
#define SPINLOCK_H

#include "types.h"
#include "param.h"
//#include "riscv.h"
#include "memlayout.h"
#include "defs.h"

// Mutual exclusion lock.
struct spinlock {
  uint locked;       // Is the lock held?

  // For debugging:
  char *name;        // Name of lock.
  struct cpu *cpu;   // The CPU holding the lock.
  uint pcs[10];      // The call stack that locked the lock.
};

#endif // SPINLOCK_H
