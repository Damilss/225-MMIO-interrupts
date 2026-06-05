# Emilio Scott
# isr.asm

.globl init 
.globl handler

.data
## ===== data ===== ##
init_msg: .asciz "\nInitializing Interrupts\n"
key_msg: .asciz "\nKey Pressed: "
key_end: .asciz "\n"

counter: .word 0



.text
## ===== code ===== ##

init:
	addi sp, sp, -16	# callee setup
	sw ra, 12(sp)
	
	# set handler address in utvec
	la t0, handler
	csrw t0, utvec
	
	# enable user external interrupt Enable in 8 bit uie 
	csrsi uie, 0x100
	
	# Enable Reciever control Register in interrupts
	li t0, 0xFFFF0000
	li t1, 2		#Enable, which is bit 1
	sw t1, 0(t0)
	
	# enable gloabl interrupts, which is bit 0 in the Reciever control register
	csrsi ustatus, 0x1	
	
	# printing message
	la a0, init_msg
	
	jal ra, printstring
	
	lw ra, 12(sp)
	addi sp, sp, 16		# callee teardown
	
	jalr zero, ra, 0
	
handler:
	# interrupt counter
	addi sp, sp, -32	# callee setup
	sw ra, 28(sp)
	sw t0, 24(sp)
	sw t1, 20(sp)
	sw t2, 16(sp)
	sw a0, 12(sp)
	sw a1, 8(sp)
		
	
	la t0, counter
	lw t1, 0(t0)		# t1 is contents of counter
	
	addi t1, t1, 1		# Adding one to counter
	sw t1, 0(t0)
	
	li t2, 5
	bne t1, t2, skip_re
	
	sw zero, 0(t0)
	
	la t3, main
	csrw t3, uepc
	
skip_re:
	
	jal ra, readchar
	mv t2, a0		# save key into t2
	
	la a0, key_msg
	
	jal ra, printstring
	
	mv a0, t2
	
	jal ra, printChar
	
	la a0, key_end
	
	jal ra, printstring
	
	mv a0, t2
	
	lw t2, 16(sp)
	lw t1, 20(sp)
	lw t0, 24(sp)
	lw ra, 28(sp)		# Callee Teardown
	
	addi sp, sp, 32
	
	uret
	
