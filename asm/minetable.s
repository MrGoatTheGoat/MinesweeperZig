.intel_syntax noprefix
.text
.globl fixTableb
fixTableb:
	mov rdx, 0
1:	cmp rdx, 100
	jae .endFixTable
	movzx rax, byte ptr [rcx]
	inc rdx
	cmp rax, 12
	jae .setBombTile
	jmp .continueFix
.setBombTile:
	mov al, 10 ; sets to explosive square (since 9 is flag and < 9 is count)
	mov byte ptr [rcx], al
.continueFix:
	inc rcx
	jmp 1b
.endFixTable:
	xor rax, rax
	ret



