# Emilio Scott
# testint

.globl main

.text

## ===== code ===== ###

main: 
	la t0, init 
	jalr ra, t0, 0 
	li a0, 42		# load *, which is  default character
	
while: 
	jal ra, printChar	# stay in while.
	b while
	

