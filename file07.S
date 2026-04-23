.section .data
lhs:
    .byte 25
rhs:
    .byte 25
flagv:
    .byte 0

.section .text
    .global main
main:
    lds r16, lhs
    lds r17, rhs
    cp r16, r17
    breq equal_case
    ldi r18, 0
    jmp done

equal_case:
    ldi r18, 1

done:
    sts flagv, r18
    ret
.end