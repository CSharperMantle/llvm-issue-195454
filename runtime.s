	.rodata
	.globl __stack_chk_guard
__stack_chk_guard:
	.quad 0xdeadbeefcafebabe
fail_msg:
	.ascii "__stack_chk_fail reached\n"
fail_msg_end:


	.text
	.globl g
g:
	ret

	.globl __stack_chk_fail
__stack_chk_fail:
	li a0, 2
	la a1, fail_msg
	li a2, fail_msg_end - fail_msg
	li a7, 64
	ecall
	li a0, 42
	li a7, 93
	ecall
1:
	j 1b

	.globl _start
_start:
	li a0, 1
	call f
	li a0, 0
	li a7, 93
	ecall
1:
	j 1b
