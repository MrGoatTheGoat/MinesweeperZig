.intel_syntax noprefix
.text
.global println
println:
	sub rsp, 40 ; this is the test file. do not use
	call puts
	add rsp, 40
	ret
charToInt:
	movzx rax, cl
	cmp rax, 48
	jb .NAN
	cmp rax, 58
	jae .NAN
	sub rax, 48
	ret
.NAN:
	mov rax, 12345
	ret
intToChar:
	movzx rax, cl
	cmp rax, 10
	jae .NAN
	add rax, 48
	ret
upperHexToInt:
	movzx rax, ch
	movzx rdx, cl
	cmp rax, 48
	jb .NAN
	cmp rax, 58
	jae .chkupr
	sub rax, 48
.handle_low:
	cmp rdx, 48
	jb .NAN
	cmp rdx, 58
	jae .chkupl
	sub rdx, 48
	jmp .uhticlean
.chkupr:
	cmp rax, 65
	jb .NAN
	cmp rax, 71
	jae .NAN
	sub rax, 55
	jmp .handle_low
.chkupl:
	cmp rdx, 65
	jb .NAN
	cmp rdx, 71
	jae .NAN
	sub rdx, 55
	jmp .uhticlean
.uhticlean:
	shl rax, 4
	or rax, rdx
	ret
