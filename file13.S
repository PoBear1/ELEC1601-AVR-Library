.section .data
arr2:
    .byte 11, 22, 33, 44, 55
idx2:
    .byte 4
ans2:
    .byte 0

.section .text
    .global main
main:
    ldi r30, lo8(arr2)
    ldi r31, hi8(arr2)
    lds r16, idx2
    add r30, r16
    clr r17
    adc r31, r17
    ld r18, Z
    sts ans2, r18
    ret
.end