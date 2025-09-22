# RISC-V Assembly Program: Grain Counting (Makopokopo)
# Makopokopo = 20L
# C++ equivalent included as multi-line comment


##include <iostream>
#using namespace std;

#int main() {
#    int grains;
#    cout << "Enter quantity of grains (L): ";
#    cin >> grains;
#    int makopokopo = grains / 20;
#    int remainder = grains % 20;
#    cout << "Makopokopo: " << makopokopo << ", Remainder: " << remainder << "L" << endl;
#    return 0;
#}


.data
prompt:      .asciz "Enter quantity of grains (L): "
output_msg:  .asciz "Makopokopo: "
remainder_msg:.asciz ", Remainder: "
newline:     .asciz "\n"

.text
.globl main
main:
    # print prompt
    li a7, 4
    la a0, prompt
    ecall

    # read integer grains
    li a7, 5
    ecall
    mv t0, a0      # t0 = grains

    # calculate makopokopo (t0 / 20)
    li t1, 20
    div t2, t0, t1 # t2 = makopokopo

    # calculate remainder (t0 % 20)
    rem t3, t0, t1 # t3 = remainder

    # print makopokopo
    li a7, 4
    la a0, output_msg
    ecall
    mv a0, t2
    li a7, 1
    ecall

    # print remainder
    li a7, 4
    la a0, remainder_msg
    ecall
    mv a0, t3
    li a7, 1
    ecall

    # print newline
    li a7, 4
    la a0, newline
    ecall

    # exit
    li a7, 10
    ecall
