; exit.asm — Exit with status code 0
;
; Tests: global directive, section directives, mov with immediate,
;        syscall instruction, labels
;
section .text
    global _start

_start:
    mov rax, 60         ; syscall number for exit
    mov rdi, 0          ; exit status 0
    syscall
