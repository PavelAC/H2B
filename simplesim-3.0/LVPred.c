#include <stdio.h>
#include <stdlib.h>
#include "LVPred.h"

/* Declararea și alocarea variabilelor în memorie */
int opt_load = 0;
int opt_history = 0;
counter_t contor_loads = 0;
counter_t contor_stores = 0;

/* Implementarea functiei pentru primele n numere prime */
void calculeaza_si_afiseaza_prime(int n) {
    if (n <= 0) return;
    int count = 0;
    int num = 2;
    fprintf(stderr, "\nPrimele %d numere prime sunt: ", n);
    
    while (count < n) {
        int is_prime = 1;
        for (int i = 2; i * i <= num; i++) {
            if (num % i == 0) {
                is_prime = 0;
                break;
            }
        }
        if (is_prime) {
            fprintf(stderr, "%d ", num);
            count++;
        }
        num++;
    }
    fprintf(stderr, "\n\n");
}
