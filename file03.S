.section .data
value_a:
    .byte 14
value_b:
    .byte 7
result_c:
    .byte 0

.section .text
    .global main
main:
    lds r16, value_a
    lds r17, value_b
    sub r16, r17
    sts result_c, r16
    ret
.end