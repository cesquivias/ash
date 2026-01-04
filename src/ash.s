.include "src/lib/parse_stack.s"

    .text

    .global _start

_start:
    PARSE_STACK

repl:

    // // write prompt
    ldr x0, =prompt
    bl print0

    // read user input
    mov x8, #63
    mov x0, #0
    ldr x1, =buff
    mov x2, #64
    svc #0

    // break if EOF
    cmp x0, #0
    beq exit

    // stick a \0 at the end of str
    sub x0, x0, #1
    mov w1, #0
    ldr x2, =buff
    strb w1, [x2, x0]

    ldr x0, =buff
    ldr x1, =argv
    bl split_args

    ldr x0, =argv
    ldr x0, [x0]
    ldr x1, =cd
    bl str0_eq

    // chdir syscall
    cmp x0, #1
    bne launch

    ldr x0, =argv
    ldr x0, [x0, #8]
    mov x8, #49
    svc #0
    b loopback

    // Launch program
launch:
    // find exec
    ldr x0, =argv
    ldr x0, [x0]
    ldr x1, =path

    ldr x0, =buff
    ldr x1, =argv
    ldr x2, =env
    ldr x2, [x2]
    bl spawn

loopback:
    b repl

    // exit
exit:
    mov x8, #93
    svc #0

    .section .bss
buff:
    .space 128

    .section .data
prompt:
    .asciz ":: "
argv:
    .xword 0
    .xword 0
    .xword 0
    .xword 0
    .xword 0
    .xword 0
    .xword 0
    .xword 0
    .xword 0
    .xword 0
env:
    .xword 0
path:
    .xword 0
cd:
    .asciz "cd"
