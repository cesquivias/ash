    .text
    
    .global int_to_str
    
    // x0: int value
    // ret: *str0 base 10 string
int_to_str:
    stp x29, x30, [sp, #-16]!
    stp x27, x28, [sp, #-16]!
    stp x25, x26, [sp, #-16]!

    mov x30, #0                 // index
    mov x29, #10                // 10
    ldr x26, =int_buff          // &int_buff
    add x26, x26, #31           // start at the end

    mov x28, #0
    strb w28, [x26]

    sub x30, x30, #1

int_to_str_ws_loop:
    cmp x0, #0
    beq int_to_str_exit

    // num % 10
    udiv x28, x0, x29
    msub x28, x28, x29, x0
    // add '0'
    add x28, x28, #48

    strb w28, [x26, x30]

    udiv x0, x0, x29
    sub x30, x30, #1

    b int_to_str_ws_loop

int_to_str_exit:
    add x30, x30, #1
    add x0, x26, x30

    ldp x25, x26, [sp], #16
    ldp x27, x28, [sp], #16
    ldp x29, x30, [sp], #16
    ret

    .section .bss
int_buff: .skip 32
