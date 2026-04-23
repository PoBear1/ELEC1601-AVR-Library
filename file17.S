.section .data
pairs:
    .byte 1, 3, 5, 7, 9, 11
sum_pairs:
    .byte 0

.section .text
    .global main
main:
    ldi r30, lo8(pairs)
    ldi r31, hi8(pairs)
    ldi r16, 0
    ldi r17, 3
    ldi r19, 0

acc_loop:
    cp r17, r19
    breq acc_done
    ld r18, Z+
    add r16, r18
    ld r18, Z+
    add r16, r18
    dec r17
    jmp acc_loop

acc_done:
    sts sum_pairs, r16
    ret
.end
