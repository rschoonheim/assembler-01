; loop.asm — Sum numbers 1 to 10 using a loop
;
; Tests: labels, cmp, jle/jmp (conditional and unconditional jumps),
;        add with register operands, loop structure
;
section .text
    global _start

_start:
    mov rcx, 1              ; counter = 1
    mov rax, 0              ; sum = 0

.loop:
    add rax, rcx            ; sum += counter
    inc rcx                 ; counter++
    cmp rcx, 11             ; compare counter with 11
    jl .loop                ; if counter < 11, continue loop

    ; Exit with sum as status code (should be 55)
    mov rdi, rax
    mov rax, 60
    syscall
