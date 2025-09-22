# RISC-V Assembly Program: Sesotho Calendar Days
# C++ equivalent (RARS-friendly comments):
# #include <iostream>
# using namespace std;
# int main() {
#     int day;
#     cout << "Enter day number (1-7): ";
#     cin >> day;
#     switch(day){
#         case 1: cout << "Mantaha"; break;
#         case 2: cout << "Labobeli"; break;
#         case 3: cout << "Laboraro"; break;
#         case 4: cout << "Labone"; break;
#         case 5: cout << "Labohlano"; break;
#         case 6: cout << "Moqebelo"; break;
#         case 7: cout << "Sontaha"; break;
#         default: cout << "Error: Invalid day"; break;
#     }
#     return 0;
# }

.data
prompt:      .asciz "Enter day number (1-7): "
day1_label:  .asciz "Mantaha\n"
day2_label:  .asciz "Labobeli\n"
day3_label:  .asciz "Laboraro\n"
day4_label:  .asciz "Labone\n"
day5_label:  .asciz "Labohlano\n"
day6_label:  .asciz "Moqebelo\n"
day7_label:  .asciz "Sontaha\n"
err_label:   .asciz "Error: Invalid day\n"

.text
.globl main
main:
    # print prompt
    li a7, 4
    la a0, prompt
    ecall

    # read day number
    li a7, 5
    ecall
    mv t0, a0      # t0 = day

    # compare and print
    li t1, 1
    beq t0, t1, D1
    li t1, 2
    beq t0, t1, D2
    li t1, 3
    beq t0, t1, D3
    li t1, 4
    beq t0, t1, D4
    li t1, 5
    beq t0, t1, D5
    li t1, 6
    beq t0, t1, D6
    li t1, 7
    beq t0, t1, D7

    # invalid input
    la a0, err_label
    li a7, 4
    ecall
    j ExitCal

D1:
    la a0, day1_label
    li a7, 4
    ecall
    j ExitCal
D2:
    la a0, day2_label
    li a7, 4
    ecall
    j ExitCal
D3:
    la a0, day3_label
    li a7, 4
    ecall
    j ExitCal
D4:
    la a0, day4_label
    li a7, 4
    ecall
    j ExitCal
D5:
    la a0, day5_label
    li a7, 4
    ecall
    j ExitCal
D6:
    la a0, day6_label
    li a7, 4
    ecall
    j ExitCal
D7:
    la a0, day7_label
    li a7, 4
    ecall

ExitCal:
    li a7, 10
    ecall
