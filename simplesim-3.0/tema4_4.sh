#!/bin/bash

BENCHMARKS=("applu" "mgrid" "compress" "cc1" "ijpeg")
METAPREDICTOARE=("AUTOMAT" "SHIFT" "NEURAL")

LIMIT=10000000
FILES_DIR="../filess"
SIMS_DIR="../sims"
OUT_DIR="rezultate_ex4"
SIM_EXEC="./sim-regpred"

mkdir -p "$OUT_DIR"

echo "=========================================="
echo " EX 4: METAPREDICTOARE (ACURATETE SI CONFIDENTA)"
echo "=========================================="

for NAME in "${BENCHMARKS[@]}"; do
    echo "--- Rulam benchmark-ul: $NAME ---"
    case $NAME in
        "ijpeg") INPUT_CMD="${SIMS_DIR}/vigo.ppm -compression.quality 90 -compression.optimize_coding 0 -compression.smoothing_factor 90 -difference.image 1 -difference.x_stride 10 -difference.y_stride 10 -verbose 1 -GO.findoptcomp" ;;
        "cc1") INPUT_CMD="${SIMS_DIR}/amptjp.i" ;;
        *) INPUT_CMD="< ${SIMS_DIR}/${NAME}.in" ;;
    esac

    for META in "${METAPREDICTOARE[@]}"; do
        SIM_OUT="${OUT_DIR}/${NAME}_${META}_simout.res"
        PROG_OUT="${OUT_DIR}/${NAME}_${META}_progout.res"
        
        # Setam flag-urile conform tipului de metapredictor
        case $META in
            "AUTOMAT") ARGS="-contextual 2 -pattern 4 -history 256 -automat 1" ;;
            "SHIFT")   ARGS="-contextual 2 -pattern 4 -history 256 -biti1 2" ;;
            "NEURAL")  ARGS="-contextual 3 -neural 1 -pattern 4 -history 256 -k 3" ;;
        esac
        
        echo "  -> Execut $META..."
        eval "$SIM_EXEC -redir:sim $SIM_OUT -redir:prog $PROG_OUT -max:inst $LIMIT -pred 3 -reg 99 $ARGS ${FILES_DIR}/${NAME}.ss $INPUT_CMD > /dev/null 2>&1"
    done
done

echo "=========================================="
echo " EXTRAGEM ACURATETEA SI CONFIDENTA...     "
echo "=========================================="

CSV_FILE="${OUT_DIR}/tabel_metapredictoare.csv"
echo "Benchmark,Metapredictor,Total_Scrieri,Incercari_Predictie,Corecte,Acuratete(%),Confidenta(%)" > "$CSV_FILE"

for NAME in "${BENCHMARKS[@]}"; do
    for META in "${METAPREDICTOARE[@]}"; do
        SIM_OUT="${OUT_DIR}/${NAME}_${META}_simout.res"
        if [ -f "$SIM_OUT" ]; then
            # Extragem valorile
            LOADS=$(grep "sim_num_loads" "$SIM_OUT" | awk '{print $2}')
            CORECTE=$(grep "valuePrediction" "$SIM_OUT" | awk '{print $2}')
            INCERCARI=$(grep "classifiedPred" "$SIM_OUT" | awk '{print $2}')
            
            if [ ! -z "$LOADS" ] && [ ! -z "$CORECTE" ] && [ ! -z "$INCERCARI" ] && [ "$LOADS" -ne 0 ] && [ "$INCERCARI" -ne 0 ]; then
                # Formule matematice
                ACURATETE=$(awk "BEGIN {printf \"%.2f\", ($CORECTE/$INCERCARI)*100}")
                CONFIDENTA=$(awk "BEGIN {printf \"%.2f\", ($INCERCARI/$LOADS)*100}")
                
                echo "$NAME ($META): Acuratete=$ACURATETE% | Confidenta=$CONFIDENTA%"
                echo "$NAME,$META,$LOADS,$INCERCARI,$CORECTE,$ACURATETE,$CONFIDENTA" >> "$CSV_FILE"
            fi
        fi
    done
done
echo "Tabel salvat in: $CSV_FILE"
