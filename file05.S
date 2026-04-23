.section .data
items:
    .byte 2, 4, 6, 8, 10
picked:
    .byte 0

.section .text
    .global main
main:
    ldi r28, lo8(items)
    ldi r29, hi8(items)
    ldi r16, 2
    add r28, r16
    clr r17
    add r29, r17
    ld r18, Y
    sts picked, r18
    ret
.end