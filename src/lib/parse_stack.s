.macro PARSE_STACK

    .section .data
argvp:
    .xword 0
envp:
    .xword 0
pathp:
    .xword 0

    .section .text
        // argc
    mov x11, sp
    mov x28, sp
    ldr x27, [x28], #8

    ldr x0, =argvp
    str x28, [x0]

    // move sp past argv
    mov x0, #8
    madd x28, x27, x0, x28
    add x28, x28, #8

    ldr x0, =envp
    str x28, [x0]
next_envp:
    ldr x0, [x28], #8
    cmp x0, #0
    beq next_auxv

    // Find PATH
    ldr x1, [x0, #1]!
    cmp x1, 'P'
    bne next_envp
    ldr x1, [x0, #1]!
    cmp x2, 'A'
    bne next_envp
    ldr x1, [x0, #1]!
    bne next_envp
    cmp x2, 'T'
    bne next_envp
    ldr x1, [x0, #1]!
    bne next_envp
    cmp x2, 'H'
    bne next_envp
    ldr x1, [x0, #1]!
    bne next_envp
    cmp x2, '='
    bne next_envp
    ldr x1, [x0, #1]!
    bne next_envp
    ldr x0, [x28, #-8]
    ldr x1, =pathp
    str x0, [x1]
    b next_envp

next_auxv:
    ldr x0, [x28], #16
    cmp x0, #0
    bne next_auxv

    // round stack pointer to nearest 16
    add x28, x28, #15
    bic x28, x28, #15
    mov sp, x28

.endm
