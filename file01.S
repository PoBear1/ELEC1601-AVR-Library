.section .data
.section .text
    .global main
main:
    ldi r16, 5
    ldi r17, 9
    mov r18, r16
    add r18, r17
    sub r18, r16
    inc r18
    dec r17
    and r18, r17
    or r18, r16
    eor r18, r17
    lsl r18
    lsr r18
    ret
.end