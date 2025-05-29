    .text

    .global _start

_start:

    // Scan initial stack data
    mov x9, sp
    // x0 = argc
    ldr x0, [x9], #8
    mov x1, #8
    mul x0, x0, x1
    // Skip argv
    add x9, x9, x0
    // skip null terminator of argv
    add x9, x9, #8
    // store *envv in env location
    ldr x0, =env
    str x9, [x0]

    // x8: last env entry
    mov x8, #0
find_last_env:
    ldr x0, [x9], #8
    cmp x0, #0
    beq buffer_last_env_init
    cmp x0, x8
    csel x8, x0, x8, gt

find_path:
    // x0 == "PATH="
    ldrb w1, [x0], #1
    cmp x1, #80
    bne find_path_end
    ldrb w1, [x0], #1
    cmp x1, #65
    bne find_path_end
    ldrb w1, [x0], #1
    cmp x1, #84
    bne find_path_end
    ldrb w1, [x0], #1
    cmp x1, #72
    bne find_path_end
    ldrb w1, [x0], #1
    cmp x1, #61
    bne find_path_end

    ldr x3, =path
    str x0, [x3]

find_path_end:
    b find_last_env

buffer_last_env_init:
    ldr x1, =buff
    mov x2, #0
buffer_last_env:
    ldrb w0, [x8], #1
    strb w0, [x1], #1
    cmp x0, #0
    beq repl
    add x2, x2, #1
    b buffer_last_env

    // Move sp to after env strings
    mov sp, x8

repl:
    ldr x0, =path
    cmp x0, #0
    beq no_path
    bl print0
no_path:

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

    ldr x0, =buff
    ldr x1, =argv
    ldr x2, =env
    ldr x2, [x2]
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
    .asciz "=> "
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
