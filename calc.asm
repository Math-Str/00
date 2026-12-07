
section .data
    menu db 10, "=== CALCULADORA ===", 10
         db "1 - Adicao", 10
         db "2 - Subtracao", 10
         db "3 - Multiplicacao", 10
         db "4 - Divisao", 10
         db "Escolha: "
    menu_len equ $ - menu

    msg1 db "Digite o primeiro numero: "
    len1 equ $ - msg1

    msg2 db "Digite o segundo numero: "
    len2 equ $ - msg2

    resultado db "Resultado: "
    len_res equ $ - resultado

    erro db "Opcao invalida!", 10
    len_erro equ $ - erro

    buffer times 32 db 0
    saida times 32 db 0

section .bss
    num1 resq 1
    num2 resq 1

section .text
    global _start

_start:
    ; Exibir menu
    mov rax, 1
    mov rdi, 1
    mov rsi, menu
    mov rdx, menu_len
    syscall

    ; Ler opcao
    mov rax, 0
    mov rdi, 0
    mov rsi, buffer
    mov rdx, 32
    syscall

    mov al, [buffer]
    sub al, '0'
    mov bl, al

    ; Ler primeiro numero
    mov rax, 1
    mov rdi, 1
    mov rsi, msg1
    mov rdx, len1
    syscall

    call ler_numero
    mov [num1], rax

    ; Ler segundo numero
    mov rax, 1
    mov rdi, 1
    mov rsi, msg2
    mov rdx, len2
    syscall

    call ler_numero
    mov [num2], rax

    ; Executar operacao
    mov rax, [num1]
    mov rcx, [num2]

    cmp bl, 1
    je adicao

    cmp bl, 2
    je subtracao

    cmp bl, 3
    je multiplicacao

    cmp bl, 4
    je divisao

    jmp fim

adicao:
    add rax, rcx
    jmp mostrar

subtracao:
    sub rax, rcx
    jmp mostrar

multiplicacao:
    imul rax, rcx
    jmp mostrar

divisao:
    cmp rcx, 0
    je fim
    cqo
    idiv rcx
    jmp mostrar

mostrar:
    ; Converter resultado para texto
    mov rdi, saida
    call converter

    ; Exibir mensagem
    mov rax, 1
    mov rdi, 1
    mov rsi, resultado
    mov rdx, len_res
    syscall

    ; Exibir numero convertido
    mov rax, 1
    mov rdi, 1
    mov rsi, saida
    mov rdx, r8
    syscall

fim:
    mov rax, 60
    xor rdi, rdi
    syscall

; Le numero inteiro positivo
ler_numero:
    xor rax, rax
    mov rdi, buffer
    mov rsi, 32

    mov rax, 0
    mov rdi, 0
    mov rsi, buffer
    mov rdx, 32
    syscall

    xor rax, rax
    xor rcx, rcx

.loop:
    mov bl, [buffer + rcx]
    cmp bl, 10
    je .done
    cmp bl, 0
    je .done
    cmp bl, '0'
    jb .done
    cmp bl, '9'
    ja .done

    imul rax, 10
    sub bl, '0'
    movzx rbx, bl
    add rax, rbx

    inc rcx
    jmp .loop

.done:
    ret

; Converte inteiro positivo para ASCII
converter:
    mov r8, 0
    mov rcx, 10

.conv:
    xor rdx, rdx
    div rcx
    add dl, '0'
    push rdx
    inc r8
    test rax, rax
    jnz .conv

    mov rcx, r8
    xor rsi, rsi

.print:
    pop rdx
    mov [rdi + rsi], dl
    inc rsi
    loop .print

    mov byte [rdi + rsi], 10
    inc r8
    ret
