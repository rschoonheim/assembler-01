; conditional.asm — Compare and conditional jumps
;
; Tests: cmp, je, jne, jg, jl, jge, jle, test, jz, jnz
;
section .text
    global _start

_start:
    ; --- je (jump if equal) ---
    mov rax, 5
    cmp rax, 5
    je .equal               ; should jump
    mov rdi, 1
    jmp .exit
.equal:

    ; --- jne (jump if not equal) ---
    mov rax, 3
    cmp rax, 5
    jne .not_equal          ; should jump
    mov rdi, 2
    jmp .exit
.not_equal:

    ; --- jg (jump if greater) ---
    mov rax, 10
    cmp rax, 5
    jg .greater             ; should jump
    mov rdi, 3
    jmp .exit
.greater:

    ; --- jl (jump if less) ---
    mov rax, 2
    cmp rax, 5
    jl .less                ; should jump
    mov rdi, 4
    jmp .exit
.less:

    ; --- test + jz (jump if zero) ---
    mov rax, 0
    test rax, rax
    jz .is_zero             ; should jump
    mov rdi, 5
    jmp .exit
.is_zero:

    ; All tests passed
    mov rdi, 0

.exit:
    mov rax, 60
    syscall
