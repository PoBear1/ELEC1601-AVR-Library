.section .data
n1:
    .byte 200
n2:
    .byte 100
carry_out:
    .byte 0
sum_out:
    .byte 0

.section .text
    .global main
main:
    lds r16, n1
    lds r17, n2
    add r16, r17
    brcc no_carry
    ldi r18, 1
    jmp store_all

no_carry:
    ldi r18, 0

store_all:
    sts carry_out, r18
    sts sum_out, r16
    ret

.end
