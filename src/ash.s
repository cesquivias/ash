    .text

    .global _start

_start:

repl:

    // write prompt
    mov x8, #64
    mov x0, #1
    ldr x1, =prompt
    ldr x2, =prompt_len
    svc #0

    // read user input
    mov x8, #63
    mov x0, #0
    ldr x1, =buff
    mov x2, #64
    svc #0

    // break if EOF
    cmp x0, #0
    bne repl
    

    // exit
    mov x8, #93
    svc #0

    .section .bss
buff:
    .space 64

    .section .data
prompt:
    .string "=> "
prompt_len = . - prompt
