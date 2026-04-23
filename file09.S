.section .data
xv:
    .byte 17
yv:
    .byte 9
maxv:
    .byte 0

.section .text
    .global main
main:
    lds r16, xv
    lds r17, yv
    cp r16, r17
    brsh use_x
    mov r18, r17
    jmp finish

use_x:
    mov r18, r16

finish:
    sts maxv, r18
    ret
.end
