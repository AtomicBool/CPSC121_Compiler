# CPSC121 Instruction Set

## Special Command
nop  
1 0  
halt  
0 0  

## Operators rA rB -> [6 iFn rA rB]
addl  
6 0 rA rB  
subl  
6 1 rA rB  
andl  
6 2 rA rB  
xorl  
6 3 rA rB

mull  
6 4 rA rB  
divl  
6 5 rA rB  
reml (remainder)  
6 6 rA rB  
left (<< left shift)  
6 7 rA rB  
right (>> right shift)  
6 8 rA rB  

## mov
rrmovl rA rB (rA to rB)  
2 0 rA rB  
irmovl $number rB (immediate number)  
3 0 F(rA) rB v(ValC)  

(* refers to the address saved in a register)
rmmovl rA, OFFSET(rB) [write rA to *rB+OFFSET]  
4 0 rA rB D(ValC)  

it calculates rB+D with ALU  
then set write=HIGH, refers to the Memory Part in the `.circ` file  

mrmovl D(rB), rA [mov *rB+D to rA]  
5 0 rA rB D  


## New Circuit
pushl rA  
A 0 rA F

popl  
B 0 rA f

call  
8 0 DST(4bytes)

ret  
9 0


## jxx 7 fn Dest (`ALU/Branch/` in `.circ`)
`F means flag, Z/S/O is zero/sign/overflow`
| 指令 | ifun | 跳转条件 |
|---|---:|---|
| jmp | 0 | unconditional |
| jle | 1 | ZF v (SF XOR OF) |
| jl | 2 | (SF XOR OF) |
| je | 3 | ZF |
| jne | 4 | ~ZF |
| jge | 5 | ~(SF XOR OF) |
| jg | 6 | cond for ~jle |

## Stack
The table explaining Y86/stack stuff was removed,
it was in the origin repo as a note for myself.