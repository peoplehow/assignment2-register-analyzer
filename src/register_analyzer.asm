section .data
    value_a     dq 100
    value_b    dq 250
    value_c   dq  500
    byte_data   db  0x3A
    word_data   dw  0x1234
    


section .text
global main
main:
    ;write your code here
    xor rax, rax
    ret