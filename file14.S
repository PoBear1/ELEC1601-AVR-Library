.section .data
memv:
    .byte 1, 0, 0

.section .text
    .global main
main:
    ldi r26, lo8(memv)
    ldi r27, hi8(memv)
    ld r16, X
    inc r16
    st X+, r16
    ld r17, X
    inc r17
    st X+, r17
    ld r18, X
    inc r18
    st X, r18
    ret
.end
