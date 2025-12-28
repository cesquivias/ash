    .text

    .global _start
_start:
    // argc
    mov x11, sp
    mov x28, sp
    ldr x27, [x28], #8

    ldr x0, =argv
    str x28, [x0]

    // move sp past argv
    mov x0, #8
    madd x28, x27, x0, x28
    add x28, x28, #8

next_envp:
    ldr x0, [x28], #8
    cmp x0, #0
    bne next_envp

next_auxv:
    ldr x0, [x28], #16
    cmp x0, #0
    bne next_auxv

    // round stack pointer to nearest 16
    add x28, x28, #15
    bic x28, x28, #15
    mov sp, x28

main:
    cmp x27, #2
    bge load_argv
    ldr x1, =cwd
    b openat

load_argv:
    ldr x1, =argv
    ldr x1, [x1]
    ldr x1, [x1, #8]

openat:
    mov x0, #-100
    mov x2, #0x0004000         // flags
    mov x3, #0
    mov x8, #56
    svc #0

    cmp x0, #0
    blt exit_err

    mov x27, x0                 // fd

getdents64:
    mov x0, x27
    ldr x1, =buff
    mov x2, #255
    mov x8, #61
    svc #0

    cmp x0, #0
    beq exit
    blt exit_err

    
    mov x26, x0                 // bytes read
    ldr x25, =buff              // &buff
    mov x24, #0                 // bytes index
iter_dents:
    ldrh w23, [x25, #16]

    add x0, x25, #19
    bl print0

    ldrb w0, [x25, #18]
    cmp x0, #4
    bne skip_dir_slash
    ldr x0, =sl
    bl print0
skip_dir_slash:

    ldr x0, =nl
    bl print0

    add x25, x25, x23
    add x24, x24, x23
    cmp x24, x26
    blt iter_dents

    b getdents64
    
exit:
    mov x8, #93
    svc #0

exit_err:
    neg w0, w0
    mov x8, #93
    svc #0


    .section .bss
buff:
    .space 255


    .section .data
argv:
    .xword 0
err:
    .asciz "err\n"
nl:
    .asciz "\n"
sl:
    .asciz "/"
cwd:
    .asciz "."
