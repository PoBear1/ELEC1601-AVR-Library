.section .data
arr:
    .byte 10, 20, 30, 40, 50, 60
outv:
    .byte 0

.section .text
    .global main
main:
    ldi r26, lo8(arr)
    ldi r27, hi8(arr)
    ld r16, X
    ldi r28, 3
    add r26, r28
    ld r17, X
    add r16, r17
    sts outv, r16
    ret
.end
