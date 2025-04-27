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

    ldr x0, =buff
    ldr x1, =argv
    bl split_args

    ldr x0, =buff
    ldr x1, =argv
    ldr x2, =env
    bl spawn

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
    .string "=> "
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
