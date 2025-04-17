    .set NULL, 0


    .text

    .global spawn
    // x0: *string0 path to binary
    // x1: *string0[] arguments
    // x2: *string0[] env variables
spawn:
    stp x29, x30, [sp, #-16]!
    stp x27, x28, [sp, #-16]!

    mov x30, x0
    mov x29, x1
    mov x28, x2

    // clone
    mov x8, #220
    mov x0, #17
    mov x1, #0
    mov x2, #0
    mov x3, #0
    mov x4, #0
    svc #0

    // if parent, wait
    cmp x0, #0
    bne spawn_ret

    // execve
    mov x0, x30
    mov x1, x29
    mov x2, x28
    mov x8, #221
    svc #0
    
    // exit (should never reach)
    mov x0, #1
    mov x8, #93
    svc #0

spawn_ret:
    mov x30, x0

    // wait4
    sub sp, sp, #16
    mov x0, #-1
    mov x1, sp
    mov x2, #0
    mov x3, #0
    mov x8, #260
    svc #0
    add sp, sp, #16

    ldp x27, x28, [sp], #16
    ldp x29, x30, [sp], #16
    ret
