#!/bin/bash

set -euo pipefail

DIRECTORY="/tmp"
TIMESTAMP=$(date +"%d-%m-%Y-%H-%M-%S")
FILENAME=$"Validacao_S.O_Linux_$(hostname)_${TIMESTAMP}.txt"
LOGFILE="$DIRECTORY/$FILENAME"

echo "##################################" > "$LOGFILE"
echo "Validação proativa S.O Linux" >> "$LOGFILE"
echo
echo "Servidor $(hostname) " >> "$LOGFILE"
echo "Data: $(date)" >> "$LOGFILE"
echo
echo "##################################" >> "$LOGFILE"
echo >> "$LOGFILE"

echo "Uso de memória" | tee -a "$LOGFILE"
echo
free -m | tee -a "$LOGFILE"
echo >> "$LOGFILE"
echo
echo "Espaço utilizado no Disco" | tee -a "$LOGFILE"
echo
df -h | tee -a "$LOGFILE"
echo
echo >> "$LOGFILE"
echo
echo "Consumo de recursos no S.O (top)" | tee -a "$LOGFILE"
echo
top -b -n 1 | tee -a "$LOGFILE"
echo >> "$LOGFILE"
echo
echo "Processos em execução" | tee -a "$LOGFILE"
echo
ps aux | tee -a "$LOGFILE"
echo
echo >> "$LOGFILE"
echo
echo "Serviços em execução" | tee -a "$LOGFILE"
echo
service --status-all | tee -a "$LOGFILE"
echo
echo >> "$LOGFILE"
echo "Validação finalizada. Log gerado em $LOGFILE"
cd /tmp/ && cp $LOGFILE /mnt/e/TESTECOPY
echo
echo " Transferência realizada para máquina de destino "
echo
