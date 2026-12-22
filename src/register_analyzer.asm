section .data
    value_a     dq 100
    value_b     dq 250
    value_c     dq 500
    byte_data   db 0x3A
    word_data   dw 0x1234
    
    numbers     dq 10, 20, 30, 40, 50
    
    bit_a       db 0x3C
    bit_b       db 0x0F
section .bss
    res_direct      resq 1
    res_indirect    resq 1
    res_based_idx   resq 1
    res_elem1       resq 1
    res_elem2       resq 1
    res_elem4       resq 1
    
    res_and         resb 1
    res_or          resb 1
    res_xor         resb 1
    res_not         resb 1
    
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

    ;AND
    mov al, [bit_a]             ; AL = 0x3C (0011 1100)
    and al, [bit_b]             ; AL = 0x3C & 0x0F = 0x0C (0000 1100)
    mov [res_and], al

    ;OR
    mov al, [bit_a]             ; AL = 0x3C (0011 1100)
    or  al, [bit_b]             ; AL = 0x3C || 0x0F = 0x3F (0011 1111)
    mov [res_or], al

    ;XOR
    mov al, [bit_a]             ; AL = 0x3C (0011 1100)
    xor al, [bit_b]             ; AL = 0x3C xor 0x0F = 0x33 (0011 0011)
    mov [res_xor], al

    ;NOT
    mov al, [bit_a]             ; AL = 0x3C (0011 1100)
    not al                      ; AL = not (1100 0011)
    mov [res_not], al
    
    xor eax, eax
    ret
