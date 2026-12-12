.intel_syntax noprefix
.text
.globl getCellBelow
.globl getCellAbove
.globl getCellNext
.globl getCellPrev
getCellBelow:
	cmp rdx, 90
	jae .OutOfBounds
	movzx rax, byte ptr [rcx + rdx + 10]
	ret
.OutOfBounds:
	mov rax, 12345
	ret
getCellAbove:
	cmp rdx, 9
	jbe .OutOfBounds
	movzx rax, byte ptr [rcx + rdx - 10]
	ret
getCellNext:
	cmp rdx, 99
	jae .OutOfBounds
	movzx rax, byte ptr [rcx + rdx + 1]
	ret
getCellPrev:
	cmp rdx, 0
	jbe .OutOfBounds
	movzx rax, byte ptr [rcx + rdx - 1]
	ret
