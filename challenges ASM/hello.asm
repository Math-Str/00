; x86-64 Assembly (Linux)

section . data
  msg db "Hello, World!", 10
  len equ $ - msg

section .text
  global _start

_start:
  ; sys_write(stdout, msg, len)
  mov rax, 1
  mov rdi, 1
  mov rsi, msg
  mov rdx, len
  syscall

  ; sys_exit(0)
  mov rax, 60
  xor rdi, rdi
  syscall
