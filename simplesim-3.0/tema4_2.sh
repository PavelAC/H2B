#!/bin/bash

BENCHMARKS=("applu" "mgrid" "compress" "cc1" "ijpeg")
LIMIT=10000000
FILES_DIR="../filess"
SIMS_DIR="../sims"
OUT_DIR="rezultate_ex2"
SIM_EXEC="./sim-regpred"

mkdir -p "$OUT_DIR"

echo "=========================================="
echo "  EX 2: PREDICTOR HIBRID PE REGISTRI      "
echo "=========================================="

for NAME in "${BENCHMARKS[@]}"; do
    echo "--- Rulam benchmark-ul: $NAME ---"

    case $NAME in
        "ijpeg") INPUT_CMD="${SIMS_DIR}/vigo.ppm -compression.quality 90 -compression.optimize_coding 0 -compression.smoothing_factor 90 -difference.image 1 -difference.x_stride 10 -difference.y_stride 10 -verbose 1 -GO.findoptcomp" ;;
        "cc1") INPUT_CMD="${SIMS_DIR}/amptjp.i" ;;
        *) INPUT_CMD="< ${SIMS_DIR}/${NAME}.in" ;;
    esac

    SIM_OUT="${OUT_DIR}/${NAME}_hybrid_simout.res"
    PROG_OUT="${OUT_DIR}/${NAME}_hybrid_progout.res"
    
    eval "$SIM_EXEC -redir:sim $SIM_OUT -redir:prog $PROG_OUT -max:inst $LIMIT -pred 3 -reg 99 -contextual 2 -pattern 4 -history 256 ${FILES_DIR}/${NAME}.ss $INPUT_CMD > /dev/null 2>&1"
done

CSV_FILE="${OUT_DIR}/tabel_hibrid.csv"
echo "Benchmark,Total_Scrieri,Predicții_Corecte,Acuratețe_Hibrid(%)" > "$CSV_FILE"

for NAME in "${BENCHMARKS[@]}"; do
    SIM_OUT="${OUT_DIR}/${NAME}_hybrid_simout.res"
    if [ -f "$SIM_OUT" ]; then
        LOADS=$(grep "sim_num_loads" "$SIM_OUT" | awk '{print $2}')
        CORECTE=$(grep "valuePrediction" "$SIM_OUT" | awk '{print $2}')
        if [ ! -z "$LOADS" ] && [ ! -z "$CORECTE" ] && [ "$LOADS" -ne 0 ]; then
            PROCENTAJ=$(awk "BEGIN {printf \"%.2f\", ($CORECTE/$LOADS)*100}")
            echo "$NAME: Acuratete Hibrid = $PROCENTAJ%"
            echo "$NAME,$LOADS,$CORECTE,$PROCENTAJ" >> "$CSV_FILE"
        fi
    fi
done
