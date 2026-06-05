#ecall test script

.text
.globl main
main:
	#stinkup the caller save registers
	li a0, -1
	li a1, -1
	li a2, -1
	li a3, -1
	li a4, -1
	li a5, -1
	li a6, -1
	li a7, -1
	li t0, -1
	li t1, -1
	li t2, -1
	li t3, -1
	li t4, -1
	li t5, -1
	li t6, -1

	#preload the callee save registers to check later.
	li s0, -1
	li s1, -1
	li s2, -1
	li s3, -1
	li s4, -1
	li s5, -1
	li s6, -1
	li s7, -1
	li s8, -1
	li s9, -1
	li s10, -1
	li s11, -1

	la	a0, startmsg
	jal	printstring


	jal	printCharTest

	jal 	readcharTest
	jal 	readstringTest
	
	jal	printintTest
	jal 	readintTest
	b	done	# once printstring works, move this line down by one.
done:
	jal	regCheck
	jal 	exit0

#should not reach this line 
	li		a7, 93
	li		a0, -1
	ecall

.data
startmsg:	.string "starting mecall test"
promptstr:	.string	"\nType a string and press enter: "
promptstr2:	.string	"\nType a shorter string and press enter: "
response:	.string	"\nYou typed :"
printintmsg1:	.string	"\nPrinting the number 4. The number is:"
printintmsg2:	.string	"\nDid you see number 4 printed?"
readintmsg1:	.string	"\nEnter the number '9' : "
readintpassmsg:	.string	"\nreadint passed. The number 9 detected."
readintfailmsg:	.string	"\nreadint failed. The number 9 not detected."
promptchar:	.string	"\nEnter the letter 'z': "
readcharpass:	.string	"\nreadchar passed. The letter z detected."
readcharfail:	.string	"\n readchar fails. The letter z was not typed."
printcharmsg:	.string "\nLets print the letter 'a' : "
printcharmsg2:	.string	"\nDid you see the letter 'a' get printed?"
regerrmsg:		.string "\nCallee Save registers corrupted"
regpassmsg:		.string "\nCallee Save register check passes"
respint:	.word 0
respchar:	.byte '\0'
respstr:	.space 20

.text

readstringTest: #8
	addi	sp, sp, -16
	sw 	ra, 12(sp)
	la 	a0, promptstr
	jal 	printstring
	la 	a0, respstr
	jal 	readstring
	la 	a0, response
	jal 	printstring
	la 	a0, respstr
	jal 	printstring
	la 	a0, promptstr2
	jal 	printstring
	la 	a0, respstr
	jal 	readstring
	la 	a0, response
	jal 	printstring

	la 	a0, respstr
	jal 	printstring
	lw 	ra, 12(sp)
	addi	sp, sp, 16
	ret
	
printCharTest: #11
	addi	sp, sp -16
	sw 	ra, 12(sp)
	la 	a0, printcharmsg
	jal 	printstring
	li 	a0, 'a'
	jal 	printChar
	lw 	ra, 12(sp)
	addi	sp, sp, 16
	ret
	
readcharTest: #12
	addi	sp, sp, -16
	sw 	ra, 12(sp)
	sw 	s0, 8(sp)

	la 	a0, promptchar
	jal 	printstring

	jal 	readchar
	li		t0, 'z'
	bne	a0, t0, notz
	la 	a0, readcharpass
	jal 	printstring
	b		endreadcharTest
notz:
	la 	a0, readcharfail
	jal 	printstring
endreadcharTest:
	lw 	s0, 8(sp)
	lw 	ra, 12(sp)
	addi	sp, sp, 16
	ret

	
printintTest: #11
	addi	sp, sp -16
	sw 	ra, 12(sp)
	la 	a0, printintmsg1
	jal 	printstring
	li 	a0, 4
	jal 	printint
	la 	a0, printintmsg2
	jal 	printstring
	lw 	ra, 12(sp)
	addi	sp, sp, 16
	ret
	
readintTest: #12
	addi	sp, sp, -16
	sw 	ra, 12(sp)
	la 	a0, readintmsg1
	jal 	printstring
	jal	readint
	li		t0, 9
	bne	a0, t0, not9
	la 	a0, readintpassmsg
	jal 	printstring
	b		endreadintTest
not9:
	la 	a0, readintfailmsg
	jal 	printstring
endreadintTest:
	lw 	ra, 12(sp)
	addi	sp, sp, 16
	ret

regCheck:
#break callee save register usage rules because I'm the boss.
	addi	sp, sp -16
	sw 	ra, 12(sp)
	li a0, -1
	bne	s0, a0, regerror
	bne	s1, a0, regerror
	bne	s2, a0, regerror
	bne	s3, a0, regerror
	bne	s4, a0, regerror
	bne	s5, a0, regerror
	bne	s6, a0, regerror
	bne	s7, a0, regerror
	bne	s8, a0, regerror
	bne	s9, a0, regerror
	bne	s10, a0, regerror
	bne	s11, a0, regerror
	la		a0, regpassmsg
	jal	printstring
	b		endregcheck

regerror:
	la		a0, regerrmsg
	jal	printstring
endregcheck:
	lw 	ra, 12(sp)
	addi	sp, sp 16
	ret

