; function_call.asm — Function calls using call and ret
;
; Tests: call, ret, stack frame setup/teardown, argument passing
;        via registers (System V AMD64 ABI), local variables
;
section .text
    global _start

; add_numbers(rdi, rsi) -> rax
; Returns the sum of two numbers.
add_numbers:
    push rbp
    mov rbp, rsp
    mov rax, rdi
    add rax, rsi
    pop rbp
    ret

; square(rdi) -> rax
; Returns rdi * rdi.
square:
    push rbp
    mov rbp, rsp
    mov rax, rdi
    imul rax, rdi
    pop rbp
    ret

_start:
    ; Call add_numbers(30, 12)
    mov rdi, 30
    mov rsi, 12
    call add_numbers        ; rax = 42

    ; Save result
    mov rbx, rax

    ; Call square(5)
    mov rdi, 5
    call square             ; rax = 25

    ; Exit with add_numbers result as status code (should be 42)
    mov rdi, rbx
    mov rax, 60
    syscall
