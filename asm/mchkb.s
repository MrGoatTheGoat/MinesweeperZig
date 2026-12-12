.intel_syntax noprefix
.text
.globl getCellBelow
getCellBelow:
	cmp rdx, 90
	jae .localErrorAsm
	movzx rax, byte ptr [rcx + rdx + 10]
	ret
.localErrorAsm:
	mov rax, 12345
	ret

