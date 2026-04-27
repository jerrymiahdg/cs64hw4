# arithmetic.asm program
# CS 64, Z.Matni
#
# 1. Prompt the user for 3 inputs: a, b, c
# 2. Calculate 64*( a - 4*b) + 9*c using only one mult instruction
# 3. Print out the result

.text
main:
	# TODO: Write your code here!
	
	li $v0, 5
	syscall
	move $t0, $v0
	li $v0, 5
	syscall
	move $t1, $v0
	li $v0, 5
	syscall
	move $t2, $v0

	sll $t3, $t1, 2
	sub $t3, $t0, $t3
	sll $t3, $t3, 6

	li $t4, 9	
	mult $t2, $t4
	mflo $t5

	add $a0, $t3, $t5

	li $v0, 1
	syscall
exit:
	# Exit SPIM: Write your code here!

	li $v0, 10
	syscall
