
irmovl $0x100, %esp

# move stuff to registers
irmovl $10, %eax
irmovl $20, %ebx

# push two variables
pushl %eax
pushl %ebx

# clear register
irmovl $0, %eax
irmovl $0, %ebx

# pop back
popl %ecx
popl %edx

halt