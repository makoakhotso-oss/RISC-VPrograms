# RISC-V Assembly Program: Cattle Wealth Classification

##include <iostream>
#using namespace std;

#int main() {
#   int cattle;
#    cout << "Enter number of cattle: ";
#    cin >> cattle;
#    if(cattle < 5)
#        cout << "Not enough for bohali";
#    else if(cattle <= 20)
#        cout << "Small herd";
#    else
#        cout << "Wealthy cattle owner";
#    return 0;
#}


.data
prompt:     .asciz "Enter number of cattle: "
not_enough: .asciz "Not enough for bohali\n"
small_herd: .asciz "Small herd\n"
wealthy:    .asciz "Wealthy cattle owner\n"

.text
.globl main
main:
    # print prompt
    li a7, 4
    la a0, prompt
    ecall

    # read number of cattle
    li a7, 5
    ecall
    mv t0, a0      # t0 = cattle

    # if cattle < 5
    li t1, 5
    blt t0, t1, NotEnough

    # if cattle <= 20
    li t2, 20
    ble t0, t2, SmallHerd

    # else wealthy
    la a0, wealthy
    li a7, 4
    ecall
    j Exit

NotEnough:
    la a0, not_enough
    li a7, 4
    ecall
    j Exit

SmallHerd:
    la a0, small_herd
    li a7, 4
    ecall

Exit:
    li a7, 10
    ecall
