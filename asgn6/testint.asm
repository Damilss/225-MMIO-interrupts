# Emilio Scott
# testint.asm

.globl main

.text

## ===== code ===== ###

main: 
	jal init
	li a0, 42		# load *, which is  default character
	
while: 
	jal ra, printChar	# stay in while.
	b while
	

