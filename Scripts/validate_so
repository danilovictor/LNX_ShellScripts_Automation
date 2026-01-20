#!/bin/bash

TIMESTAMP=$(date +"%Y-%m-%d_%H%M%S")
FILENAME="log_${TIMESTAMP}.txt"
CONTENT="O Arquivo de Log foi criado em $TIMESTAMP"
DIRECTORY="/tmp/


echo " ################################## "
echo
echo " Validação proativa S.O Linux "
echo
echo
echo " Uso de memória "
echo
free -m
free -m > /tmp/$FILENAME
echo
echo " Espaço utilizado no Disco "
echo
df -h
df -h > /tmp/$FILENAME
echo
echo " Consumo de recursos no S.O"
echo
top -b -n 1
top > /tmp/$FILENAME
echo
echo "Exportando processos rodando no S.O"
echo
ps aux > /tmp/$FILENAME
echo
echo " Serviços em execução "
service --status-all
service --status-all > /$DIRECTORY/$FILENAME
echo
echo " $CONTENT "
echo
