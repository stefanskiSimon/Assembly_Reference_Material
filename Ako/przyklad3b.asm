; wersja z osemkowego na dziesietny

.686
.model flat
extern __write : PROC
extern __read : PROC
extern _ExitProcess@4 : PROC
public _main
.data
znaki db 12 dup (?)
wejscie db 10 dup (?)

; obszar instrukcji (rozkazów) programu
.code

wyswietl_eax PROC
pusha

mov esi, 10 ; indeks w tablicy 'znaki'
mov ebx, 10 ; dzielnik równy 10 ( zmiana na z osemkowego na dziesietny btw )

konwersja:
mov edx, 0 ; zerowanie starszej czêœci dzielnej
div ebx ;
add dl, 30H ; zamiana reszty z dzielenia na kod ASCII
mov znaki [esi], dl; zapisanie cyfry w kodzie ASCII
dec esi ; zmniejszenie indeksu
cmp eax, 0 ; sprawdzenie czy iloraz = 0
jne konwersja ; skok, gdy iloraz niezerowy

; wype³nienie pozosta³ych bajtów spacjami i wpisanie
; znaków nowego wiersza

wypeln:
or esi, esi
jz wyswietl ; skok, gdy ESI = 0
mov byte PTR znaki [esi], 20H ; kod spacji
dec esi ; zmniejszenie indeksu
jmp wypeln

wyswietl:
mov byte PTR znaki [0], 0AH ; kod nowego wiersza
mov byte PTR znaki [11], 0AH ; kod nowego wiersza
; wyœwietlenie cyfr na ekranie
push dword PTR 12 ;
push dword PTR OFFSET znaki
push dword PTR 1
call __write 
add esp, 12 ; usuniêcie parametrów ze stosu

popa
ret
wyswietl_eax ENDP

wczytaj_do_eax PROC
; odczyt z klawiatury
push dword PTR 10
push dword PTR OFFSET wejscie
push dword PTR 0 ; klawiatura
call __read
add esp, 12

mov ecx, eax
mov esi, OFFSET wejscie
xor eax, eax
;mov ebx, 10

pobierz_cyfre:
movzx edx, byte PTR [esi]
cmp dl, 0AH ; sprawdzamy znak nowej linii i powrotu karetki
je end_pobierz_cyfre
cmp dl, 0DH
je end_pobierz_cyfre

; zmiana z ASCII na liczbe

sub dl, 30H ; nie poprawny znak to wywalamy
jb end_pobierz_cyfre
cmp dl, 7
ja end_pobierz_cyfre

mov ebx, 8
imul eax, ebx ; operacja 
add eax, edx
inc esi
dec ecx
jnz pobierz_cyfre

end_pobierz_cyfre:
ret ; powrot
wczytaj_do_eax ENDP

_main PROC
call wczytaj_do_eax
call wyswietl_eax
push 0
call _ExitProcess@4

_main ENDP
END