#ifndef LVPRED_H
#define LVPRED_H

#include "machine.h"
#include "stats.h"

/* Variabile pentru opțiunile de simulare */
extern int opt_load;
extern int opt_history;

/* Contoare pentru Load și Store */
extern counter_t contor_loads;
extern counter_t contor_stores;

/* Prototip pentru funcția de numere prime */
void calculeaza_si_afiseaza_prime(int n);

#endif /* LVPRED_H */
