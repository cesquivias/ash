    .text

    .global print0
    // x0: *str0
print0:
    stp x29, x30, [sp, #-16]!
    stp x27, x28, [sp, #-16]!

    mov x28, x0

    bl str0len
    mov x30, x0

    mov x8, #64
    mov x0, #1
    mov x1, x28
    mov x2, x30
    svc #0

print0_return:
    ldp x27, x28, [sp], #16
    ldp x29, x30, [sp], #16
    ret
