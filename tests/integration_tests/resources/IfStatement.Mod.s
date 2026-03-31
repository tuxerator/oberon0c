	.file	"IfStatement.Mod"
	.text
	.globl	WriteInt
	.p2align	4
	.type	WriteInt,@function
WriteInt:
	.cfi_startproc
	pushq	%rax
	.cfi_def_cfa_offset 16
	movl	%edi, %esi
	movl	%edi, 4(%rsp)
	movl	$.LintFmt, %edi
	xorl	%eax, %eax
	callq	printf@PLT
	popq	%rax
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end0:
	.size	WriteInt, .Lfunc_end0-WriteInt
	.cfi_endproc

	.globl	WriteLn
	.p2align	4
	.type	WriteLn,@function
WriteLn:
	.cfi_startproc
	pushq	%rax
	.cfi_def_cfa_offset 16
	movw	$10, 4(%rsp)
	leaq	4(%rsp), %rdi
	xorl	%eax, %eax
	callq	printf@PLT
	popq	%rax
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end1:
	.size	WriteLn, .Lfunc_end1-WriteLn
	.cfi_endproc

	.globl	main
	.p2align	4
	.type	main,@function
main:
	.cfi_startproc
	movq	i@GOTPCREL(%rip), %rax
	movb	$0, (%rax)
	movq	j@GOTPCREL(%rip), %rcx
	movb	$1, (%rcx)
	movq	k@GOTPCREL(%rip), %rcx
	movb	$1, (%rcx)
	xorl	%ecx, %ecx
	testb	%cl, %cl
	jne	.LBB2_3
	movb	$1, %cl
	testb	%cl, %cl
	je	.LBB2_3
	movb	$1, (%rax)
.LBB2_3:
	xorl	%eax, %eax
	retq
.Lfunc_end2:
	.size	main, .Lfunc_end2-main
	.cfi_endproc

	.type	.LintFmt,@object
	.section	.rodata,"a",@progbits
.LintFmt:
	.asciz	"%d"
	.size	.LintFmt, 3

	.type	i,@object
	.bss
	.globl	i
i:
	.byte	0
	.size	i, 1

	.type	j,@object
	.globl	j
j:
	.byte	0
	.size	j, 1

	.type	k,@object
	.globl	k
k:
	.byte	0
	.size	k, 1

	.section	".note.GNU-stack","",@progbits
