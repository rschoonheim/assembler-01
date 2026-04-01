; memory.asm — Memory addressing modes
;
; Tests: direct addressing, register indirect, displacement,
;        base+index, base+index*scale+displacement,
;        section .bss (resb), section .data (dq)
;
section .data
    values dq 10, 20, 30, 40, 50

section .bss
    buffer resb 64

section .text
    global _start

_start:
    ; --- Direct addressing ---
    mov rax, [values]           ; rax = 10

    ; --- Displacement addressing ---
    mov rbx, [values + 8]       ; rbx = 20

    ; --- Register indirect addressing ---
    lea rsi, [values]
    mov rcx, [rsi]              ; rcx = 10

    ; --- Base + displacement ---
    mov rdx, [rsi + 16]        ; rdx = 30

    ; --- Base + index * scale ---
    mov rcx, 3
    mov rax, [rsi + rcx * 8]   ; rax = values[3] = 40

    ; --- Base + index * scale + displacement ---
    mov rcx, 1
    mov rax, [rsi + rcx * 8 + 16]  ; rax = values[1+2] = values[3] = 40

    ; --- Write to BSS buffer ---
    lea rdi, [buffer]
    mov qword [rdi], 99
    mov rax, [rdi]              ; rax = 99

    ; Exit with rax as status code
    mov rdi, rax
    mov rax, 60
    syscall
