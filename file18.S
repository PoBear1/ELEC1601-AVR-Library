.section .data
mval:
    .byte 8
nval:
    .byte 3
out_if:
    .byte 0

.section .text
    .global main
main:
    lds r16, mval
    lds r17, nval
    cp r16, r17
    brne noteq
    ldi r18, 100
    jmp storev

noteq:
    cp r16, r17
    brlo lower
    ldi r18, 50
    jmp storev

lower:
    ldi r18, 25

storev:
    sts out_if, r18
    ret
.end
