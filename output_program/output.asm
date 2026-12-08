irmovl $0x4000, %esp
irmovl $0x4000, %ebp
irmovl $0, %r13
irmovl $0, %r14
call main
halt

# Function print_number
print_number:
pushl %ebp
rrmovl %esp, %ebp
irmovl $4, %ecx
subl %ecx, %esp
irmovl $1, %eax
rmmovl %eax, -4(%ebp)
L1:
mrmovl 8(%ebp), %eax
pushl %eax
mrmovl -4(%ebp), %eax
rrmovl %eax, %ebx
popl %eax
divl %ebx, %eax
pushl %eax
irmovl $10, %eax
popl %ecx
subl %eax, %ecx
jl L2
mrmovl -4(%ebp), %eax
pushl %eax
irmovl $10, %eax
rrmovl %eax, %ebx
popl %eax
mull %ebx, %eax
rmmovl %eax, -4(%ebp)
jmp L1
L2:
L3:
mrmovl -4(%ebp), %eax
pushl %eax
irmovl $0, %eax
popl %ecx
subl %eax, %ecx
jle L4
irmovl $4, %ecx
subl %ecx, %esp
mrmovl 8(%ebp), %eax
pushl %eax
mrmovl -4(%ebp), %eax
rrmovl %eax, %ebx
popl %eax
divl %ebx, %eax
rmmovl %eax, -8(%ebp)
mrmovl 8(%ebp), %eax
pushl %eax
mrmovl -8(%ebp), %eax
pushl %eax
mrmovl -4(%ebp), %eax
rrmovl %eax, %ebx
popl %eax
mull %ebx, %eax
rrmovl %eax, %ebx
popl %eax
subl %ebx, %eax
rmmovl %eax, 8(%ebp)
mrmovl -8(%ebp), %eax
pushl %eax
irmovl $48, %eax
rrmovl %eax, %ebx
popl %eax
addl %ebx, %eax
rrmovl %eax %r14
irmovl $128 %r14
mrmovl -4(%ebp), %eax
pushl %eax
irmovl $10, %eax
rrmovl %eax, %ebx
popl %eax
divl %ebx, %eax
rmmovl %eax, -4(%ebp)
jmp L3
L4:
irmovl $0, %eax
rrmovl %ebp, %esp
popl %ebp
ret
rrmovl %ebp, %esp
popl %ebp
ret

# Function factorial
factorial:
pushl %ebp
rrmovl %esp, %ebp
mrmovl 8(%ebp), %eax
pushl %eax
irmovl $1, %eax
popl %ecx
subl %eax, %ecx
jg L5
irmovl $1, %eax
rrmovl %ebp, %esp
popl %ebp
ret
jmp L6
L5:
L6:
mrmovl 8(%ebp), %eax
pushl %eax
mrmovl 8(%ebp), %eax
pushl %eax
irmovl $1, %eax
rrmovl %eax, %ebx
popl %eax
subl %ebx, %eax
pushl %eax
call factorial
irmovl $4, %ecx
addl %ecx, %esp
rrmovl %eax, %ebx
popl %eax
mull %ebx, %eax
rrmovl %ebp, %esp
popl %ebp
ret
rrmovl %ebp, %esp
popl %ebp
ret

# Function main
main:
pushl %ebp
rrmovl %esp, %ebp
irmovl $5, %eax
pushl %eax
call factorial
irmovl $4, %ecx
addl %ecx, %esp
pushl %eax
call print_number
irmovl $4, %ecx
addl %ecx, %esp
irmovl $0, %eax
rrmovl %ebp, %esp
popl %ebp
ret
rrmovl %ebp, %esp
popl %ebp
ret