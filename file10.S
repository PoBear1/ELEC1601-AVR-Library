.section .data
counter:
    .byte 5
acc:
    .byte 0

.section .text
    .global main
main:
    ldi r16, 0
    lds r17, counter

loop_start:
    cp r17, r16
    breq loop_end
    add r16, r17
    dec r17
    jmp loop_start

loop_end:
    sts acc, r16
    ret
.end