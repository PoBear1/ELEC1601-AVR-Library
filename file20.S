.section .data
basev:
    .byte 7
steps:
    .byte 5
outv2:
    .byte 0

.section .text
    .global main
main:
    lds r16, basev
    lds r17, steps
    ldi r18, 0

repeat_loop:
    cp r18, r17
    brsh repeat_done
    inc r16
    inc r18
    jmp repeat_loop

repeat_done:
    sts outv2, r16
    ret
.end
