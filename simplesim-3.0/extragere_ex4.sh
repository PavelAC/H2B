#!/bin/bash

BENCHMARKS=("applu" "mgrid" "compress" "cc1" "ijpeg")
ASSOC_VALUES=(0 1)
OUT_DIR="rezultate_simulare_4"
CSV_FILE="${OUT_DIR}/tabel_ex4.csv"

echo "=========================================="
echo " EXTRAGEM DATELE - VARIANTA ANTIGLONT     "
echo "=========================================="

echo "Benchmark;Assoc;Total_Loads;ValuePrediction;Ap(%);T1;T2;SpeedUp(%)" > "$CSV_FILE"

for NAME in "${BENCHMARKS[@]}"; do
    for A in "${ASSOC_VALUES[@]}"; do
        SIM_OUT="${OUT_DIR}/${NAME}_assoc${A}_simout.res"
        
        if [ -f "$SIM_OUT" ]; then
            # Cautam valorile DOAR folosind sintaxa oficiala din blocul 'simulation statistics'
            # (unde cuvantul e la inceput de linie, urmat de spatii, apoi numarul)
            
            # Folosim comanda grep + awk pentru precizie chirurgicala:
            LOADS=$(grep -E "^sim_num_loads\s+" "$SIM_OUT" | awk '{print $2}')
            PREDS=$(grep -E "^valuePrediction\s+" "$SIM_OUT" | awk '{print $2}')
            T1=$(grep -E "^T1\s+" "$SIM_OUT" | awk '{print $2}')
            T2=$(grep -E "^T2\s+" "$SIM_OUT" | awk '{print $2}')

            if [ -n "$LOADS" ] && [ -n "$PREDS" ] && [ -n "$T1" ] && [ -n "$T2" ] && [ "$LOADS" -ne 0 ] && [ "$T2" -ne 0 ]; then
                # Calcul Ap
                AP=$(awk "BEGIN {printf \"%.2f\", ($PREDS/$LOADS)*100}")
                
                # Calcul SpeedUp
                SPEEDUP=$(awk "BEGIN {printf \"%.2f\", ($T1/$T2 - 1)*100}")
                
                TIP="Mapat Direct"
                if [ "$A" -eq 1 ]; then TIP="Asociativa"; fi
                
                echo "$NAME ($TIP): Ap=$AP% | SpeedUp=$SPEEDUP%"
                
                # Inlocuim punctul cu virgula pentru Excel
                AP_RO="${AP/./,}"
                SPEEDUP_RO="${SPEEDUP/./,}"
                
                echo "$NAME;$A;$LOADS;$PREDS;$AP_RO%;$T1;$T2;$SPEEDUP_RO%" >> "$CSV_FILE"
            else
                echo "Eroare la extragere pt $SIM_OUT (unele statistici oficiale lipsesc)"
            fi
        else
            echo "Eroare: $SIM_OUT nu exista!"
        fi
    done
    echo "------------------------------------------"
done

echo "GATA! Tabelul a fost salvat in: $CSV_FILE"
