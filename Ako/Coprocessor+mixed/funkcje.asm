.686
.model flat

public _pole_kola
public _obwod_kola

.data
	;pi dd 3.14

.code
	_pole_kola PROC
		push ebp
		mov ebp, esp

		finit
		fld dword ptr [ebp + 8]
		fld st(0)
		fmulp st(1), st(0)
		fldpi
		fmulp st(1), st(0) ; w  st(0) zostaje wynik pi * r^2
	    pop ebp
		ret
	_pole_kola ENDP

	_obwod_kola PROC
		push ebp
		mov ebp, esp
		finit
		fld dword ptr [ebp + 8]
		fldpi
		fmulp st(1), st(0)
		fld st(0)
		fadd st(0), st(0) ; w  st(0) zostaje wynik 2 * pi * r
		pop ebp
		ret
	_obwod_kola ENDP
END