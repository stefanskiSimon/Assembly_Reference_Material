; ciag fibonacciego

; notatka na przyszlosc: dyrektywy .686 i .model flat
; nie sa potrzebne, bo pamiec jest zawsze plaska dla x64
; a ml64 jest wylacznie dla x64

.code
fib PROC ; rcx ma tablice, rdx ma liczbe n

; notatka: zapisujemy wartosci rejestrow, by ich orginalne wartosci zwrocic
; kiedy skonczy sie program, poniewaz funkcja main w C tez uzywa tych rejestrow jako wskaznikow
push rbx 
push rsi
push rdi

cmp rdx, 0
jle koniec

xor rbx, rbx ; indeks tablicy
mov rsi, 1
mov rdi, 1 ; liczniki

fib_loop:
	
	mov [rcx + rbx * 8], rsi ; kazdy element to 8 bajtow

	mov rax, rsi
	add rax, rdi
	mov rsi, rdi
	mov rdi, rax

	inc rbx
	cmp rbx, rdx
	jl fib_loop


koniec:

	mov rax, rbx
	pop rdi
	pop rsi
	pop rbx
	ret
	
fib ENDP

END