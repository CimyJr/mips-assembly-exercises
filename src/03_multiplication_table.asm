# Exercise 3 — Multiplication table (1 to 10)
# Course: Computer Architecture (Arquitetura de Computadores) — IFCE

.data
    space: .asciiz " "

.text
.globl main

main:
    # Read the base integer
    li $v0, 5
    syscall
    move $t0, $v0

    # Initialize upper bound (11) and counter (1)
    li $t1, 11
    li $t2, 1

loop:
    # Multiply base by counter and print result
    mul $t3, $t0, $t2
    move $a0, $t3
    li $v0, 1
    syscall

    # Print space separator
    la $a0, space
    li $v0, 4
    syscall

    # Increment counter and loop until 10
    addi $t2, $t2, 1
    bne $t2, $t1, loop

    # Exit program
    li $v0, 10
    syscall
