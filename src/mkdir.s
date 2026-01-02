.include "src/lib/parse_stack.s"

    .text

    .global _start
_start:
    PARSE_STACK

    cmp x27, #2
    blt #exit_err

    mov x0, #-100
    ldr x1, =argvp
    ldr x1, [x1]
    ldr x1, [x1, #8]            // load second arg pointer
    mov x2, #0777
    mov x8, #34
    svc #0

    cmp x0, #0
    blt exit_err

    mov x0, #0
    mov x8, #93
    svc #0

exit_err:
    neg x0, x0
    mov x8, #93
    svc #0
