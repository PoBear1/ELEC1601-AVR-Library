.section .data
shift_in:
    .byte 19
shift_l:
    .byte 0
shift_r:
    .byte 0

.section .text
    .global main
main:
    lds r16, shift_in
    mov r17, r16
    mov r18, r16
    lsl r17
    lsr r18
    sts shift_l, r17
    sts shift_r, r18
    ret
.end
