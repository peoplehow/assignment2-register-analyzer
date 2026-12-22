section .data
    value_a     dq 100
    value_b     dq 250
    value_c     dq 500
    byte_data   db 0x3A
    word_data   dw 0x1234
    
    numbers     dq 10, 20, 30, 40, 50

section .bss
    res_direct      resq 1
    res_indirect    resq 1
    res_based_idx   resq 1
    res_elem1       resq 1
    res_elem2       resq 1
    res_elem4       resq 1
    
section .text
    global main

main:
    mov rbp, rsp
    ;ATask 1
    mov rax, [value_a]
    mov rbx, [value_b]
    mov rcx, [value_c] 
    mov al,  [byte_data]
    mov dx,  [word_data]

    ;ATask 2
    mov rax, 0x123456789ABCDEF0 
    mov al,  0x55               
    mov ax,  0x1122 
    mov eax, 0xAABBCCDD   
    
    ;Part B
    mov rax, rbx
    mov rcx, 100
    mov rdx, 0x1234

    ;Part B Task 1
    mov rax, [numbers]          
    mov [res_direct], rax

    ;Part B Task 2
    lea rbx, [numbers]
    mov rax, [rbx]
    mov [res_indirect], rax

    ;Part B Task 3
    mov rcx, 2                  
    mov rax, [rbx + rcx*8]
    mov [res_based_idx], rax

    ;Part B Task 4
    mov rax, [rbx + 8]          
    mov [res_elem1], rax

    mov rax, [rbx + 16]         
    mov [res_elem2], rax

    mov rax, [rbx + 32]         
    mov [res_elem4], rax
    ;zf
    mov rax, 25
    sub rax, 25

    ;sf
    mov ax, 3
    sub ax, 5             

    ;of
    mov al, 127
    add al, 1     

    
    xor eax, eax
    ret
