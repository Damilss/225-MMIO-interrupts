# Emilio Scott
# MMIO.asm

.globl printint
.globl printstring
.globl printChar
.globl readchar
.globl readint
.globl readstring
.globl exit0

.data
## ===== data ===== ##
exitmsg: .asciz "\n-- program is finished running (0) --\n"

.text 
## ===== code ===== ##

printint:
	#start of printint routine.
	addi sp, sp, -16	# Callee Setup
	sw ra, 12(sp)
	
	addi a0, a0, 48		# Turning number value into ascii value 
	
	jal ra, printChar	# sending to printChar
	
	
	lw ra, 12(sp)		# Callee teardown
	addi sp, sp, 16
	
	jalr zero, ra, 0
	
printstring:
	# This function prints a string
	addi sp, sp, -16	# Callee setup
	sw ra, 12(sp)
	sw s0, 8(sp)
	
	mv s0, a0
	
printstringforloop:
	lbu a0, 0(s0)		# Load starting memory address of array
	
	beqz a0, printstringforloopdone
	
	
	jal ra, printChar
	
	addi s0, s0, 1		# Move to next memory address
	
	b printstringforloop
	
printstringforloopdone: 
	lw s0, 8(sp)
	lw ra, 12(sp)
	
	addi sp, sp, 16		# Callee teardown
	
	jalr zero, ra, 0
	
printChar:
	li t0, 0xFFFF0008	# 0xFFFF0008 = TCR (transmitter control)

wait_display:
	lw t1, 0(t0)
	andi t1, t1, 1
	beqz t1, wait_display
	
	li t0, 0xFFFF000C	# Displays data (0xFFFF000c = TDR (transmitter data))
	sb a0, 0(t0)
	
	jalr zero, ra, 0
	
readchar:
	li t0, 0xFFFF0000	# Receiver Control Register (RCR)
	
wait_key:
	lw t1, 0(t0)
	andi t1, t1, 1
	beqz t1, wait_key
	
	li t0, 0xFFFF0004	# 0xFFFF0004 = RDR (data)
	lbu a0, 0(t0)
	
	jalr zero, ra, 0
	
readint:
	# This function reads an integer, places the value in a0.
	addi sp, sp, -16	# callee setup
	sw ra, 12(sp)
	
	jal ra, readchar	# Retrieve ascii value of int
	
	addi a0, a0, -48	# converitng the ascii value returned from readchar into numerical value
	
	
	lw ra, 12(sp)		# callee teardown
	addi sp, sp, 16
	
	jalr zero, ra, 0	# return
	
readstring:
	# This function reads a String.
	# callee setup
	addi sp, sp, -16
	sw ra, 12(sp)
	sw s0, 8(sp)
	sw s1, 4(sp)
	
	mv s0, a0
	
readstringloop:
	jal ra, readchar
	li t0, 0x0A
	
	beq a0, t0, readstringdone
	
	sb a0, 0(s0)
	addi s0,s0,1
	
	b readstringloop
	
readstringdone:
	
	sb zero, 0(s0)		# callee teardown
	lw s1, 4(sp)
	lw s0, 8(sp)
	lw ra, 12(sp)
	
	addi sp, sp, 16
	
	jalr zero, ra, 0
	
exit0:
	la a0, exitmsg		# load exit message stated per assignment
	jal ra, printstring
	
	li a7, 10
	ecall
	
	
	
	
	
	
	
	
