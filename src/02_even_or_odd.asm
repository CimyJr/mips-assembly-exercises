# Exercise 2 — Even or odd check
# Course: Computer Architecture (Arquitetura de Computadores) — IFCE
# Note: Added the missing .data strings (msg_odd / msg_even) and the jump
#       to `end` after printing the odd case so the program runs properly
#       in MARS / QtSpim.

.data
    msg_odd:  .asciiz "Odd\n"
    msg_even: .asciiz "Even\n"

.text
.globl main

main:
    # Read an integer
    li $v0, 5
    syscall
    move $t0, $v0

    # Divide by 2 and get the remainder in $s2
    li $s0, 2
    div $s1, $t0, $s0
    mfhi $s2

    # If remainder == 0, jump to even branch
    beq $s2, $zero, even

    # Odd case
    la $a0, msg_odd
    li $v0, 4
    syscall
    j end

even:
    # Even case
    la $a0, msg_even
    li $v0, 4
    syscall

end:
    # Exit program
    li $v0, 10
    syscall
