.intel_syntax noprefix
.text
.global println
println:
	sub rsp, 40
	call puts
	add rsp, 40
	ret
