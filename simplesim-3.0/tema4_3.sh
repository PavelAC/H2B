#!/bin/bash

BENCHMARKS=("applu" "mgrid" "compress" "cc1" "ijpeg")
REGISTRI=(1 29 30 31)
TEHNICI=("LV" "INC" "CTX" "HYB")

LIMIT=10000000
FILES_DIR="../filess"
SIMS_DIR="../sims"
OUT_DIR="rezultate_ex3"
SIM_EXEC="./sim-regpred"

mkdir -p "$OUT_DIR"

echo "=========================================="
echo " EX 3: COMPARARE TEHNICI PE REGISTRI SPECIFICI"
echo "=========================================="

for NAME in "${BENCHMARKS[@]}"; do
    case $NAME in
        "ijpeg") INPUT_CMD="${SIMS_DIR}/vigo.ppm -compression.quality 90 -compression.optimize_coding 0 -compression.smoothing_factor 90 -difference.image 1 -difference.x_stride 10 -difference.y_stride 10 -verbose 1 -GO.findoptcomp" ;;
        "cc1") INPUT_CMD="${SIMS_DIR}/amptjp.i" ;;
        *) INPUT_CMD="< ${SIMS_DIR}/${NAME}.in" ;;
    esac

    for REG in "${REGISTRI[@]}"; do
        echo "--- Benchmark: $NAME | Registru: $REG ---"
        
        for TECH in "${TEHNICI[@]}"; do
            SIM_OUT="${OUT_DIR}/${NAME}_reg${REG}_${TECH}_simout.res"
            PROG_OUT="${OUT_DIR}/${NAME}_reg${REG}_${TECH}_progout.res"
            
            # Definim argumentele in functie de tehnica
            case $TECH in
                "LV")  ARGS="-contextual 0 -history 1" ;;
                "INC") ARGS="-contextual 0 -history 256" ;;
                "CTX") ARGS="-contextual 1 -pattern 4 -history 256" ;;
                "HYB") ARGS="-contextual 2 -pattern 4 -history 256" ;;
            esac
            
            echo "  -> Rulam $TECH pe \$$REG..."
            eval "$SIM_EXEC -redir:sim $SIM_OUT -redir:prog $PROG_OUT -max:inst $LIMIT -pred 3 -reg $REG $ARGS ${FILES_DIR}/${NAME}.ss $INPUT_CMD > /dev/null 2>&1"
        done
    done
done

CSV_FILE="${OUT_DIR}/tabel_comparare.csv"
echo "Benchmark,Registru,Tehnica,Acuratete(%)" > "$CSV_FILE"

for NAME in "${BENCHMARKS[@]}"; do
    for REG in "${REGISTRI[@]}"; do
        for TECH in "${TEHNICI[@]}"; do
            SIM_OUT="${OUT_DIR}/${NAME}_reg${REG}_${TECH}_simout.res"
            if [ -f "$SIM_OUT" ]; then
                LOADS=$(grep "sim_num_loads" "$SIM_OUT" | awk '{print $2}')
                CORECTE=$(grep "valuePrediction" "$SIM_OUT" | awk '{print $2}')
                if [ ! -z "$LOADS" ] && [ ! -z "$CORECTE" ] && [ "$LOADS" -ne 0 ]; then
                    PROCENTAJ=$(awk "BEGIN {printf \"%.2f\", ($CORECTE/$LOADS)*100}")
                    echo "$NAME,$REG,$TECH,$PROCENTAJ" >> "$CSV_FILE"
                fi
            fi
        done
    done
done
echo "Tabel salvat in: $CSV_FILE"
