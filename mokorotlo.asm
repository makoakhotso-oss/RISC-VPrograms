# RISC-V Assembly Program: Basotho Hat (Centered Triangle)
# C++ equivalent (RARS-friendly comments):
# #include <iostream>
# using namespace std;
# int main() {
#     int n;
#     cout << "Enter height of hat: ";
#     cin >> n;
#     for(int i=1; i<=n; i++){
#         for(int j=1; j<=n-i; j++) cout << " ";
#         for(int k=1; k<=2*i-1; k++) cout << "*";
#         cout << endl;
#     }
#     return 0;
# }

.data
prompt: .asciz "Enter height of hat: "
space:  .asciz " "
star:   .asciz "*"
newline:.asciz "\n"

.text
.globl main
main:
    # print prompt
    li a7, 4
    la a0, prompt
    ecall

    # read height n
    li a7, 5
    ecall
    mv t0, a0      # t0 = n

    li t1, 1       # row counter i = 1

OuterLoop:
    bgt t1, t0, ExitHat  # if i > n, exit

    # print spaces: n - i
    sub t2, t0, t1       # t2 = n - i
    li t3, 0             # space counter
SpaceLoop:
    bge t3, t2, StarLoop
    li a7, 4
    la a0, space
    ecall
    addi t3, t3, 1
    j SpaceLoop

StarLoop:
    # print stars: 2*i -1
    slli t4, t1, 1        # t4 = 2*i
    addi t4, t4, -1       # t4 = 2*i -1
    li t5, 0              # star counter
StarLoop2:
    bge t5, t4, NewlineLoop
    li a7, 4
    la a0, star
    ecall
    addi t5, t5, 1
    j StarLoop2

NewlineLoop:
    li a7, 4
    la a0, newline
    ecall

    addi t1, t1, 1        # i++
    j OuterLoop

ExitHat:
    li a7, 10
    ecall
