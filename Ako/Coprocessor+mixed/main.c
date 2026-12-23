#include <stdio.h>

extern float pole_kola(float r);
extern float obwod_kola(float r);

int main() {
	float r;
	scanf_s("%f", &r);

	float pole = pole_kola(r);
	float obwod = obwod_kola(r);

	printf("\n%f", pole);
	printf("\n%f", obwod);
}