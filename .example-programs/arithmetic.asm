; arithmetic.asm — Basic arithmetic operations
;
; Tests: add, sub, imul, idiv, inc, dec, neg, mov between registers,
;        mov with immediates
;
section .text
    global _start

_start:
    ; --- Addition ---
    mov rax, 10
    mov rbx, 20
    add rax, rbx           ; rax = 30

    ; --- Subtraction ---
    mov rcx, 50
    sub rcx, 15            ; rcx = 35

    ; --- Increment / Decrement ---
    inc rcx                ; rcx = 36
    dec rax                ; rax = 29

    ; --- Multiplication ---
    mov rax, 6
    mov rbx, 7
    imul rax, rbx          ; rax = 42

    ; --- Division ---
    mov rax, 100
    xor rdx, rdx           ; clear rdx before division
    mov rcx, 10
    idiv rcx               ; rax = 10 (quotient), rdx = 0 (remainder)

    ; --- Negation ---
    mov rax, 42
    neg rax                ; rax = -42

    ; Exit with the remainder as status code
    mov rax, 60
    mov rdi, rdx
    syscall
