# maximum.asm program
# CS 64, Z.Matni
#
# Get 3 integer inputs from the user (std.in)
# Reveal the maximum absolute value (e.g., entering -3, 2, 1 will give the answer 3)
# See assignment description for details

#Data Area (i.e. memory setup directive)
.data
	# TODO: Complete these incomplete declarations / initializations

	prompt: .asciiz "Enter the next number:\n"
	newline: .asciiz "\n"
	max: .asciiz "Maximum: "

#Text Area (i.e. instructions/code directive)
.text

main:

	# TODO: Write your code here
    # You can have other labels expressed here, if you need to
	
	la $a0, prompt
	li $v0, 4
	syscall
	li $v0, 5
	syscall
	slt $t0, $v0, $zero
	beq $t0, $zero, a
	sub $t1, $zero, $v0
	j ae
a:
	move $t1, $v0
ae:
	la $a0, prompt
	li $v0, 4
	syscall
	li $v0, 5
	syscall
	slt $t0, $v0, $zero
	beq $t0, $zero, f
	sub $t2, $zero, $v0
	j fe
f:
	move $t2, $v0
fe:
	la $a0, prompt
	li $v0, 4
	syscall
	li $v0, 5
	syscall
	slt $t0, $v0, $zero
	beq $t0, $zero, c
	sub $t3, $zero, $v0
	j ce
c:	
	move $t3, $v0
ce:
	
	move $t4, $t1
	slt $t5, $t4, $t2
	beq $t5, $zero d
	move $t4, $t2
d:
	slt $t5, $t4, $t3
	beq $t5, $zero e
	move $t4, $t3
e:
	la $a0, max
	li $v0, 4
	syscall
	move $a0, $t4
	li $v0, 1
	syscall
	la $a0, newline
	li $v0, 4
	syscall
	

exit:
	# TODO: Write code to properly exit a SPIM simulation
	
	li $v0, 10
	syscall
