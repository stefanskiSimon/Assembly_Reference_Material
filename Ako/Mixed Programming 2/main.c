#include <stdio.h>
#include <stdlib.h>

extern __int64 fib(__int64* tab, __int64 n);

int main() {
	__int64 n;
	scanf_s("%lld", &n);

	__int64* tab = (__int64*)malloc(n * sizeof(__int64));
	if (!tab) {
		printf("Blad alokacji pamieci\n");
		return 1;
	}

	fib(tab, n);

	for (__int64 i = 0; i < n; i++) {
		printf("%lld ", tab[i]);
	}
	printf("\n");
	free(tab);

	return 0;
}