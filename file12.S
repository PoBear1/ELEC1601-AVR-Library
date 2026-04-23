.section .data
a1:
    .byte 9
b1:
    .byte 4
res1:
    .byte 0

.section .text
    .global main
main:
    lds r16, a1
    lds r17, b1
    cp r16, r17
    brlo else_part
    sub r16, r17
    jmp done

else_part:
    add r16, r17

done:
    sts res1, r16
    ret
.end