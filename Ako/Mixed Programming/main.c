#define _CRT_SECURE_NO_WARNINGS

#include <stdlib.h>
#include <stdio.h>

int sprawdz_czy_pierwsza(int * n);

int main() {
	int n;
	scanf("%d", &n);
	int wynik;
	wynik = sprawdz_czy_pierwsza(&n);
	if (wynik) {
		printf("Tak");
	}
	else {
		printf("Nie");
	}
	return 0;
}