    .text

    .global _start

_start:

repl:

    // write prompt
    mov x8, #64
    mov x0, #1
    ldr x1, =prompt
    mov x2, #3
    svc #0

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

    // set entry as first arg of argv
    ldr x8, =buff
    ldr x1, =argv
    str x8, [x1]

    ldr x0, =buff
    // x1 already stored
    ldr x2, =env
    bl spawn

    b repl

    // exit
exit:
    mov x8, #93
    svc #0

    .section .bss
buff:
    .space 64

    .section .data
prompt:
    .string "=> "
pathname:
    .asciz "/usr/bin/ls"
argv:
    .xword pathname
    .xword 0
env:
    .xword 0
