    .text
    
    .global trim
    
    // x0: str addr
    // x1: str len
    // ret: pointer to first non-whitespace char
trim:
    stp x29, x30, [sp, #-16]!

    mov x29, #0                 // byte
    add x28, x0, x1             // end index

trim_loop:
    // break if index == end index
    cmp x0, x28
    beq trim_exit

    ldrb w29, [x0]
    cmp x29, #9
    beq trim_next
    cmp x29, #10
    beq trim_next
    cmp x29, #11
    beq trim_next
    cmp x29, #12
    beq trim_next
    cmp x29, #13
    beq trim_next
    cmp x29, #32
    beq trim_next

    b trim_exit

trim_next:
    add x0, x0, #1
    b trim_loop
    

trim_exit:
    ldp x29, x30, [sp], #16
    ret
