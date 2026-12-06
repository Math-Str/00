section .data
    msg db "Contando...", 10
    len equ $ - msg

section .text
    global _start

_start:
    mov rax, 1
    mov rdi, 1
    mov rsi, msg
    mov rdx, len
    syscall

    mov rcx, 5

loop_start:
    mov rax, rcx

    ; Exemplo de repetição
    push rcx
    mov rax, 1
    mov rdi, 1
    mov rsi, msg
    mov rdx, len
    syscall
    pop rcx

    loop loop_start

    mov rax, 60
    xor rdi, rdi
    syscall
