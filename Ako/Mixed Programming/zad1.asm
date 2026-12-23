.686
.model flat

public _sprawdz_czy_pierwsza

.code

_sprawdz_czy_pierwsza PROC
	push ebp
	mov ebp, esp
	push esi

	mov ecx, [ebp + 8]
	mov ecx, [ecx]
	cmp ecx, 2
	jl not_prime

	mov esi, 2

check_loop:
	mov eax, esi
	mul esi
	cmp eax, ecx
	ja is_prime

	mov eax, ecx
	xor edx, edx
	div esi
	cmp edx, 0
	je not_prime

	inc esi
	jmp check_loop

not_prime:
	mov eax, 0
	jmp cleanup

is_prime:
	mov eax, 1

cleanup:
	pop esi
	pop ebp
	ret
_sprawdz_czy_pierwsza ENDP
END