.section .data
src:
    .byte 1, 2, 3, 4
dst:
    .space 4

.section .text
    .global main
main:
    ldi r30, lo8(src)
    ldi r31, hi8(src)
    ldi r26, lo8(dst)
    ldi r27, hi8(dst)
    ld r16, Z+
    st X+, r16
    ld r16, Z+
    st X+, r16
    ld r16, Z+
    st X+, r16
    ld r16, Z+
    st X+, r16
    ret
.end
