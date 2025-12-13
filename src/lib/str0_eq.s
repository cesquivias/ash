    .text

    .global str0_eq

    // x0: *str0
    // x1: *str0
    // ret: bool
str0_eq:
    stp x29, x30, [sp, #-16]!
    stp x27, x28, [sp, #-16]!

char_eq:
    ldrb w30, [x0], #1
    ldrb w29, [x1], #1

    // if a[i] == 0 {
    cmp x30, #0
    bne is_other_0

    //   if b[i] == 0 return true
    cmp x29, #0
    beq is_equal

    //   else return false
    b not_equal

    // } else if b[i] == 0 return false
is_other_0:
    cmp x29, #0
    beq not_equal

    // else if a[i] != b[i] return false
    cmp x29, x30
    bne not_equal

    // else continue
    b char_eq

is_equal:
    mov x0, #1
    b return

not_equal:
    mov x0, #0

return:
    ldp x27, x28, [sp], #16
    ldp x29, x30, [sp], #16
    ret
