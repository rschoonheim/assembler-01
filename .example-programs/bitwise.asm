; bitwise.asm — Bitwise operations
;
; Tests: and, or, xor, not, shl, shr, rol, ror, bt
;
section .text
    global _start

_start:
    ; --- AND ---
    mov rax, 0xFF
    and rax, 0x0F           ; rax = 0x0F

    ; --- OR ---
    mov rbx, 0xF0
    or rbx, 0x0F            ; rbx = 0xFF

    ; --- XOR ---
    mov rcx, 0xAA
    xor rcx, 0xFF           ; rcx = 0x55

    ; --- NOT ---
    mov rdx, 0
    not rdx                 ; rdx = 0xFFFFFFFFFFFFFFFF

    ; --- Shift left ---
    mov rax, 1
    shl rax, 4              ; rax = 16

    ; --- Shift right ---
    mov rbx, 64
    shr rbx, 2              ; rbx = 16

    ; --- Rotate left ---
    mov rcx, 1
    rol rcx, 3              ; rcx = 8

    ; --- Rotate right ---
    mov rdx, 8
    ror rdx, 3              ; rdx = 1

    ; --- XOR self to zero ---
    mov rax, 12345
    xor rax, rax            ; rax = 0

    ; Exit with 0
    mov rdi, rax
    mov rax, 60
    syscall
