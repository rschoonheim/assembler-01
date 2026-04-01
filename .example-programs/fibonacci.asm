; fibonacci.asm — Compute the 10th Fibonacci number
;
; Tests: combination of mov, add, cmp, jl, inc, register-to-register
;        operations, loop with conditional jump
;
; Fibonacci: 0, 1, 1, 2, 3, 5, 8, 13, 21, 34, ...
; The 10th Fibonacci number (0-indexed) is 55.
;
section .text
    global _start

_start:
    mov rax, 0              ; fib(0) = 0
    mov rbx, 1              ; fib(1) = 1
    mov rcx, 2              ; counter, start at fib(2)

.fib_loop:
    mov rdx, rax
    add rdx, rbx            ; rdx = fib(n-2) + fib(n-1)
    mov rax, rbx            ; shift: fib(n-2) = old fib(n-1)
    mov rbx, rdx            ; shift: fib(n-1) = new fib(n)
    inc rcx
    cmp rcx, 11             ; compute up to fib(10)
    jl .fib_loop

    ; Exit with fib(10) as status code (should be 55)
    mov rdi, rbx
    mov rax, 60
    syscall
