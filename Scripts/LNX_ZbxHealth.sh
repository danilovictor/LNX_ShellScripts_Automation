#!/bin/bash

set -euo pipefail

DIRECTORY="/tmp"
TIMESTAMP=$(date +"%d-%m-%Y-%H-%M-%S")
FILENAME=$"Validacao_S.O_LinuxZBX_$(hostname)_${TIMESTAMP}.txt"
LOGFILE="$DIRECTORY/$FILENAME"

echo "##################################" > "$LOGFILE"
echo "Validação proativa S.O Linux Zabbix Server" >> "$LOGFILE"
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
echo " Tamanho atual pasta LOG Zabbix " | tee -a "$LOGFILE"
sudo ls -lht /var/log/zabbix | tee -a "$LOGFILE"
echo >> "$LOGFILE"
echo
echo " Tamanho atual pasta arquivos de configurações Zabbix Server"
ls -lht /etc/zabbix/ | tee -a "$LOGFILE"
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
echo " Status Serviço Zabbix Server"
echo
sudo systemctl status zabbix-server | tee -a "$LOGFILE"
echo
echo " Status Frontend NGINX"
sudo systemctl status nginx | tee -a "$LOGFILE"
echo
echo >> "$LOGFILE"
echo
echo " Status Database MySQL"
sudo systemctl status mysqld | tee -a "$LOGFILE"
echo
echo >> "$LOGFILE"
echo
echo "Serviços em execução" | tee -a "$LOGFILE"
echo
systemctl list-units | tee -a "$LOGFILE"
echo
echo " Verificação Database Zabbix"
sudo mysql -u root -e " USE zabbix; SHOW STATUS;" | tee -a "$LOGFILE"
echo
echo >> "$LOGFILE"
echo "Validação finalizada. Log gerado em $LOGFILE"

echo
echo " Transferência realizada para máquina de destino "
echo
