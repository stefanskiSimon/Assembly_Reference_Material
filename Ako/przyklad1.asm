; program przykładowy (wersja 32-bitowa)
.686
.model flat
extern _ExitProcess@4 : PROC
extern _GetStdHandle@4 : PROC
extern _WriteFile@20 : PROC
extern _SetConsoleOutputCP@4 : PROC
public _main

.data
tekst db 10, 'Nazywam si', 234, ' Szymon Stefa', 241, 'ski, 208285 ' , 10
db 'M', 243, 'j pierwszy 32-bitowy program '
db 'asemblerowy dzia', 179, 'a ju', 191, ' poprawnie!', 10
bytesWritten dd 0

.code
_main PROC
    ; pobierz uchwyt konsoli (STD_OUTPUT_HANDLE = -11)
    push 1250
    call _SetConsoleOutputCP@4 ; ustawia kodowanie konsoli na windows-1250

    push -11
    call _GetStdHandle@4        ; EAX = handle

    mov ecx, 103                 ; liczba znaków do wypisania
    push 0                      ; lpOverlapped = NULL
    push OFFSET bytesWritten    ; lpNumberOfBytesWritten
    push ecx                    ; nNumberOfBytesToWrite
    push OFFSET tekst           ; lpBuffer
    push eax                    ; hFile (uchwyt)
    call _WriteFile@20

    push 0
    call _ExitProcess@4
_main ENDP
END _main