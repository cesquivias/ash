.include "src/lib/parse_stack.s"

    .text

    .global _start
_start:
    PARSE_STACK

    ldr x10, =argvp
    ldr x10, [x10]
    add x10, x10, #8

print_arg:
    ldr x0, [x10], #8
    cmp x0, #0
    beq exit

    bl print0
    ldr x0, =sp
    bl print0
    b print_arg

exit:
    ldr x0, =nl
    bl print0

    mov x0, #0
    mov x8, #93
    svc #0

    .section .data
nl:
    .asciz "\n"
sp:
    .asciz " "
