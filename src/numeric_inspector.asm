section .data
;initializing variables
byte_value db 0x2A
word_value dw 0x1234
dword_value dd 0x12345678
qword_value dq 0x1122334455667788
first_number dq 125
second_number dq 8
signed_number dq -37
MULTIPLIER equ 3 ;constant

section .bss
;space for loaded values
stored_byte resq 1
stored_word resq 1
stored_dword resq 1
stored_qword resq 1
stored_first resq 1
stored_second resq 1

;space for operation results
addition_result resq 1
subtraction_result resq 1
multiplication_result resq 1
quotient resq 1
remainder resq 1
signed_addition resq 1

section .text
global main
main:
    mov rbp, rsp; for correct debugging
    ;loading into register with zero extension and no zx
    movzx rax, byte [byte_value]
    movzx rcx, word [word_value]
    mov r8d, [dword_value]
    mov r9, [qword_value]
    mov r10, [first_number]
    mov r11, [second_number]
    
    ;save register values in memory
    mov [stored_byte], rax
    mov [stored_word], rcx
    mov [stored_dword], r8
    mov [stored_qword], r9
    mov [stored_first], r10
    mov [stored_second], r11
    
    ;addition: 125+8
    mov rax, r10
    add rax, r11
    mov [addition_result], rax
    
    ;subtraction: 125-8
    mov rax, r10
    sub rax, r11
    mov [subtraction_result], rax
    
    ;multiplication: 125*8
    mov rax, r10
    imul rax, r11
    mov [multiplication_result], rax
    
    ;unsigned division: 125/8
    mov rax, r10
    xor rdx, rdx
    div r11
    mov [quotient], rax
    mov [remainder], rdx
    
    ;signed addition: -37+8
    mov rax, [signed_number]
    add rax, r11
    mov [signed_addition], rax
    
    
    xor rax, rax
    ret
