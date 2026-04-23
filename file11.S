.section .data
limitv:
    .byte 6
sumv:
    .byte 0

.section .text
    .global main
main:
    ldi r16, 0
    ldi r17, 0
    lds r18, limitv

for_test:
    cp r17, r18
    brsh for_done
    add r16, r17
    inc r17
    jmp for_test

for_done:
    sts sumv, r16
    ret
.end