# x86 Assembly function to add two numbers
.section .text
.global add_numbers

# Function: add_numbers
# Parameters: Two integers in registers %rdi and %rsi (first and second parameter)
# Returns: Sum in %rax register
add_numbers:
    movq    %rdi, %rax    # Move first parameter to %rax
    addq    %rsi, %rax    # Add second parameter to %rax
    ret                   # Return with result in %rax