; stack.asm — Push and pop operations on the stack
;
; Tests: push, pop, rsp manipulation, stack frame (rbp),
;        sub/add on rsp for local variables
;
section .text
    global _start

_start:
    ; Save values on the stack
    push 10
    push 20
    push 30

    ; Pop them back in reverse order
    pop rax                 ; rax = 30
    pop rbx                 ; rbx = 20
    pop rcx                 ; rcx = 10

    ; Set up a stack frame with local variable space
    push rbp
    mov rbp, rsp
    sub rsp, 16             ; allocate 16 bytes for locals

    mov qword [rbp - 8], 42 ; store local variable
    mov rax, [rbp - 8]      ; load it back

    ; Tear down the stack frame
    mov rsp, rbp
    pop rbp

    ; Exit with loaded value as status code (should be 42)
    mov rdi, rax
    mov rax, 60
    syscall
