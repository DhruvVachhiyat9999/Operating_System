#ifndef PROC_INCLUDE_
#define PROC_INCLUDE_

/*
 * proc.h -- per-CPU and per-process definitions for ARM xv6
 *
 * This header provides:
 *  - struct cpu: per-CPU state (we support one CPU but keep the structure)
 *  - struct context: registers saved during kernel context switch
 *  - enum procstate / struct proc: per-process state including syscall_count
 *
 * Keep in sync with swtch.S / trapframe definitions.
 */

#include "types.h"
#include "param.h"   /* defines NCPU, NPROC, NOFILE, etc. */
#include "mmu.h"     /* defines pde_t, page constants */
#include "spinlock.h"

/* Forward declarations for types we only point to here */
struct file;
struct inode;
struct trapframe;

/* Per-CPU state (minimal; xv6 uses only one CPU in many class projects) */
struct cpu {
    uchar           id;             /* index into cpus[] */
    struct context* scheduler;      /* swtch() here to enter scheduler */
    volatile uint   started;        /* Has the CPU started? */

    int             ncli;           /* Depth of pushcli nesting. */
    int             intena;         /* Were interrupts enabled before pushcli? */

    /* Cpu-local pointers used by the kernel (set at boot/runtime). */
    struct cpu*     cpu;            /* pointer to self (optional convenience) */
    struct proc*    proc;           /* currently-running process */
};

extern struct cpu cpus[NCPU];
extern int ncpu;

/* convenience globals (per-cpu pointers used in kernel code) */
extern struct cpu* cpu;
extern struct proc* proc;

/* Saved registers for kernel context switches.
 * Keep this consistent with swtch.S
 */
struct context {
    /* svc-mode callee-saved registers saved across context switch */
    uint    r4;
    uint    r5;
    uint    r6;
    uint    r7;
    uint    r8;
    uint    r9;
    uint    r10;
    uint    r11;
    uint    r12;
    uint    lr;    /* return address (link register) */
};

/* Process states */
enum procstate { UNUSED, EMBRYO, SLEEPING, RUNNABLE, RUNNING, ZOMBIE };

/* Per-process state */
struct proc {
    uint                sz;             /* Size of process memory (bytes) */
    pde_t*              pgdir;          /* Page table */
    char*               kstack;         /* Bottom of kernel stack for this process */
    enum procstate      state;          /* Process state */
    volatile int        pid;            /* Process ID */
    struct proc*        parent;         /* Parent process */
    struct trapframe*   tf;             /* Trap frame for current syscall */
    struct context*     context;        /* swtch() here to run process */
    void*               chan;           /* If non-zero, sleeping on chan */
    int                 killed;         /* If non-zero, have been killed */
    struct file*        ofile[NOFILE];  /* Open files */
    struct inode*       cwd;            /* Current directory */
    char                name[16];       /* Process name (debugging) */

    /* New: number of system calls this process has invoked.
     * Maintained by the kernel syscall dispatcher (incremented on each syscall).
     */
    int                 syscall_count;
};

/* Kernel helpers / printers (defined in proc.c) */
void procdump(void);       /* original procdump (prints basic table + stack dump) */
void procdump_ps(void);    /* new ps printer: prints PID, PPID, NAME, STATE, SYSCALLS */

#endif /* PROC_INCLUDE_ */

