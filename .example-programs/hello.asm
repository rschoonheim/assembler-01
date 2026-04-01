; hello.asm — Write "Hello, World!" to stdout and exit
;
; Tests: section .data, db directive, label references,
;        mov with immediates/labels, syscall (write + exit)
;
section .data
    msg db "Hello, World!", 10    ; string with newline
    msg_len equ $ - msg           ; length of the string

section .text
    global _start

_start:
    mov rax, 1              ; syscall number for write
    mov rdi, 1              ; file descriptor: stdout
    mov rsi, msg            ; pointer to string
    mov rdx, msg_len        ; length of string
    syscall

    mov rax, 60             ; syscall number for exit
    mov rdi, 0              ; exit status 0
    syscall
