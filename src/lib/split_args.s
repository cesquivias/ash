    .text

    .global split_args

    // x0: *command
    // x1: *argv
split_args:
    stp x29, x30, [sp, #-16]!
    stp x27, x28, [sp, #-16]!

    // x30: char
    mov x29, #0
    mov x28, #0 // is_in_arg?

is_whitespace:
    ldrb w30, [x0]

    cmp w30, #0
    beq exit

    cmp w30, #32
    bne a_word

    // is a space
    strb w29, [x0]
    mov x28, #0
    b loop_back

a_word:
    // is a word
    cmp x28, #0
    bne loop_back

    // starting a new arg
    mov x28, #1
    str x0, [x1], #8

loop_back:
    add x0, x0, #1
    b is_whitespace

exit:
    // end arg list with null
    str x29, [x1]

    ldp x27, x28, [sp], #16
    ldp x29, x30, [sp], #16
    ret
