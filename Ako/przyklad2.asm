.686
.model flat
extern _ExitProcess@4 : PROC
extern __write : PROC 
extern __read : PROC 
extern _SetConsoleOutputCP@4 : PROC
extern _SetConsoleCP@4 : PROC
public _main

.data
tekst_pocz db 10, 'Prosze napisaæ jakiœ tekst i nacisnac Enter', 10
koniec_t db ?
magazyn db 80 dup (?)
nowa_linia db 10, 13
liczba_znakow dd ?

; Zmienne
pokemon_stan db 0       ; 0 - mala, 1 - wielka
liczba_slow    dd 0
liczba_liter   dd 0
liczba_malych  dd 0
liczba_wielkich dd 0
poprzedni_znak db 32    ;

; Komunikaty
msg_podsumowanie db 10, 'Statystyka:', 10
len_podsumowanie equ $ - msg_podsumowanie

msg_s db 'Ilosc slow: '
len_s equ $ - msg_s
msg_l db 'Ilosc liter: '
len_l equ $ - msg_l
msg_m db 'Ilosc malych liter: '
len_m equ $ - msg_m
msg_w db 'Ilosc wielkich liter: '
len_w equ $ - msg_w

buf_liczba db 12 dup (?)

.code

wyswietl_komunikat MACRO adres, dlugosc
    push dlugosc
    push OFFSET adres
    push 1
    call __write
    add esp, 12
ENDM

_main PROC
    ; Ustawienie kodowania strony (CP1250)
    mov eax, 1250
    push eax
    call _SetConsoleOutputCP@4 
    add esp, 4
    mov eax, 1250
    push eax
    call _SetConsoleCP@4
    add esp, 4

    ; Wyœwietlenie tekstu pocz¹tkowego
    mov ecx, (OFFSET koniec_t) - (OFFSET tekst_pocz)
    push ecx
    push OFFSET tekst_pocz 
    push 1 
    call __write 
    add esp, 12 

    ; Czytanie wiersza z klawiatury
    push 80 
    push OFFSET magazyn
    push 0 
    call __read 
    add esp, 12 

    mov liczba_znakow, eax
    mov ecx, eax
    cmp ecx, 0
    jle koniec_programu

    mov ebx, 0          ; indeks pocz¹tkowy

ptl: 
    mov dl, magazyn[ebx] ; pobranie kolejnego znaku

    cmp dl, 10
    je dalej_petla
    cmp dl, 13
    je dalej_petla

    cmp dl, ' '
    je jest_spacja
    cmp poprzedni_znak, ' '
    jne sprawdzenie_litery
    inc liczba_slow

sprawdzenie_litery:
    mov poprzedni_znak, dl
    jmp sprawdz_czy_to_litera

jest_spacja:
    mov poprzedni_znak, dl
    jmp dalej_petla

sprawdz_czy_to_litera:    
    cmp dl, 185
    je polska
    cmp dl, 230
    je polska
    cmp dl, 234
    je polska
    cmp dl, 179
    je polska
    cmp dl, 241
    je polska
    cmp dl, 243
    je polska
    cmp dl, 156
    je polska
    cmp dl, 159
    je polska
    cmp dl, 191
    je polska

    cmp dl, 165
    je polska
    cmp dl, 198
    je polska
    cmp dl, 202
    je polska
    cmp dl, 163
    je polska
    cmp dl, 209
    je polska
    cmp dl, 211
    je polska
    cmp dl, 140
    je polska
    cmp dl, 143
    je polska
    cmp dl, 175
    je polska

    cmp dl, 'A'
    jl sprawdz_male_ascii
    cmp dl, 'Z'
    jg sprawdz_male_ascii
    add dl, 32          
    jmp zwykla_litera

sprawdz_male_ascii:
    cmp dl, 'a'
    jl dalej_petla
    cmp dl, 'z'
    jg dalej_petla  
    jmp zwykla_litera

polska:
    inc liczba_liter

    cmp dl, 185
    jne pc_230
    sub dl, 20
    jmp zlicz_polska_wielka
pc_230:
    cmp dl, 230
    jne pc_234
    sub dl, 32
    jmp zlicz_polska_wielka
pc_234:
    cmp dl, 234
    jne pc_179
    sub dl, 32
    jmp zlicz_polska_wielka
pc_179:
    cmp dl, 179
    jne pc_241
    sub dl, 16
    jmp zlicz_polska_wielka
pc_241:
    cmp dl, 241
    jne pc_243
    sub dl, 32
    jmp zlicz_polska_wielka
pc_243:
    cmp dl, 243
    jne pc_156
    sub dl, 32
    jmp zlicz_polska_wielka
pc_156:
    cmp dl, 156
    jne pc_159
    sub dl, 16
    jmp zlicz_polska_wielka
pc_159:
    cmp dl, 159
    jne pc_191
    sub dl, 16
    jmp zlicz_polska_wielka
pc_191:
    cmp dl, 191
    jne zlicz_polska_wielka
    sub dl, 16

zlicz_polska_wielka:
    inc liczba_wielkich
    jmp zapisz_znk

zwykla_litera:
    inc liczba_liter
    cmp pokemon_stan, 0
    je przelacznik_pokemon

    ; pokemon_stan == 1: wielka
    cmp dl, 'a'
    jl przelacznik_pokemon
    cmp dl, 'z'
    jg przelacznik_pokemon  
    sub dl, 32
    inc liczba_wielkich
    xor pokemon_stan, 1
    jmp zapisz_znk

przelacznik_pokemon:
    cmp dl, 'A'
    jl pokemon_check
    cmp dl, 'Z'
    jg pokemon_check
    ; To wielka litera, zamieniamy na ma³¹
    add dl, 32
    inc liczba_malych
    xor pokemon_stan, 1
    jmp zapisz_znk

pokemon_check:
    inc liczba_malych
    xor pokemon_stan, 1

zapisz_znk:
    mov magazyn[ebx], dl

dalej_petla: 
    inc ebx 
    dec ecx          ; ochrona 127-bajtow
    jnz ptl 

    wyswietl_komunikat magazyn, liczba_znakow
    wyswietl_komunikat nowa_linia, 2

    wyswietl_komunikat msg_podsumowanie, len_podsumowanie

    wyswietl_komunikat msg_s, len_s
    mov eax, liczba_slow
    call wypisz_liczbe

    wyswietl_komunikat msg_l, len_l
    mov eax, liczba_liter
    call wypisz_liczbe

    wyswietl_komunikat msg_m, len_m
    mov eax, liczba_malych
    call wypisz_liczbe

    wyswietl_komunikat msg_w, len_w
    mov eax, liczba_wielkich
    call wypisz_liczbe

koniec_programu:
    push 0
    call _ExitProcess@4 
_main ENDP

wypisz_liczbe PROC
    pushad
    mov edi, OFFSET buf_liczba + 11
    mov byte ptr [edi], 10      ; nowa linia
    mov ecx, 10
    mov eax, eax

    test eax, eax
    jnz konwersja
    dec edi
    mov byte ptr [edi], '0'
    mov ecx, 1
    jmp wyswietl_buf

konwersja:
    xor edx, edx
    div ecx
    add dl, '0'
    dec edi
    mov [edi], dl
    test eax, eax
    jnz konwersja

wyswietl_buf:
    mov edx, OFFSET buf_liczba + 12
    sub edx, edi
    push edx
    push edi
    push 1
    call __write
    add esp, 12
    popad
    ret
wypisz_liczbe ENDP

END