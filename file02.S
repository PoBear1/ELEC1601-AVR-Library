.section .data
buf:
    .space 8
nums:
    .byte 3, 6, 9, 12
word1:
    .ascii "ABCD"
word2:
    .asciz "HELLO"

.section .text
    .global main
main:
    lds r16, nums
    lds r17, nums+1
    add r16, r17
    sts buf, r16
    ret
.end
