.section .data
leftv:
    .byte 240
rightv:
    .byte 15
mix1:
    .byte 0
mix2:
    .byte 0
mix3:
    .byte 0

.section .text
    .global main
main:
    lds r16, leftv
    lds r17, rightv
    mov r18, r16
    and r18, r17
    mov r19, r16
    or r19, r17
    mov r20, r16
    eor r20, r17
    sts mix1, r18
    sts mix2, r19
    sts mix3, r20
    ret
.end