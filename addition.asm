section .text
    global add_numbers
    
; Function to add two 32-bit integers
; Parameters: two integers passed on the stack (after return address)
; Returns: sum in EAX register
add_numbers:
    push ebp          ; Save base pointer
    mov ebp, esp      ; Set up stack frame
    
    mov eax, [ebp+8]   ; Load first parameter into EAX
    add eax, [ebp+12]  ; Add second parameter to EAX
    
    pop ebp           ; Restore base pointer
    ret               ; Return with result in EAX