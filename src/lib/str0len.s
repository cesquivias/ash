    .text

    .global str0len
    // x0: *str0
    // ret: len to null char
str0len:
    stp x29, x30, [sp, #-16]!
    mov x29, sp
    stp x27, x28, [sp, #-16]!

    mov x28, #0
    mov x30, x0
    mov x0, #0
count:
    ldrb w29, [x30], #1
    cmp w29, w28
    beq str0len_return
    add x0, x0, #1
    b count

str0len_return:
    ldp x27, x28, [sp], #16
    ldp x29, x30, [sp], #16
    ret
