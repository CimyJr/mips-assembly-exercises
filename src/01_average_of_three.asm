# Exercise 1 — Integer average of 3 numbers
# Course: Computer Architecture (Arquitetura de Computadores) — IFCE

.data
.text
.globl main

main:
    # Read first integer
    li $v0, 5
    syscall
    move $t0, $v0

    # Read second integer
    li $v0, 5
    syscall
    move $t1, $v0

    # Read third integer
    li $v0, 5
    syscall
    move $t2, $v0

    # Sum the three values
    add $t3, $t0, $t1
    add $t3, $t3, $t2

    # Divide the sum by 3 (integer average)
    li $s0, 3
    div $s1, $t3, $s0

    # Print the result
    move $a0, $s1
    li $v0, 1
    syscall

    # Exit program
    li $v0, 10
    syscall
