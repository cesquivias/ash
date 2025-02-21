    .text
    
    .global str_to_int
    
    // x0: str addr
    // x1: str len
    // ret: int value. zero if no number
str_to_int:
    stp x29, x30, [sp, #-16]!
    stp x27, x28, [sp, #-16]!

    mov x30, #0                 // index
    mov x29, #0                 // byte
    mov x28, #0                 // output
    mov x27, #10

str_to_int_ws_loop:
    // break if index > len
    cmp x30, x1
    bge str_to_int_exit

    ldrb w29, [x0, x30]
    // if < '0'
    cmp x29, #48
    blt str_to_int_exit
    // if > '9'
    cmp x29, #57
    bgt str_to_int_exit

    sub x29, x29, #48
    madd x28, x28, x27, x29

    add x30, x30, #1
    b str_to_int_ws_loop

str_to_int_exit:
    mov x0, x28
    ldp x27, x28, [sp], #16
    ldp x29, x30, [sp], #16
    ret
