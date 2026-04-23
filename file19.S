.section .data
countdown:
    .byte 4
prod:
    .byte 1

.section .text
    .global main
main:
    lds r16, countdown
    ldi r17, 1
    ldi r18, 0

while_top:
    cp r16, r18
    breq while_done
    add r17, r16
    dec r16
    jmp while_top

while_done:
    sts prod, r17
    ret
.end
