#!/bin/bash
# Script de instalação do Zabbix Agent 2 (v7.2) no Ubuntu 22.04
# Autor: Danilo Victor & ChatGPT
# Data: $(date +"%d/%m/%Y")

# ======== CONFIGURAÇÕES ========
ZBX_SERVER="192.168.70.120"   # IP do servidor Zabbix
ZBX_HOSTNAME=$(hostname)  # Nome do host no Zabbix
ZBX_VERSION="7.0"

# ======== INÍCIO ========
echo "[INFO] Atualizando pacotes..."
apt update

echo "[INFO] Baixando repositório do Zabbix $ZBX_VERSION..."
wget https://repo.zabbix.com/zabbix/${ZBX_VERSION}/release/ubuntu/pool/main/z/zabbix-release/zabbix-release_latest_${ZBX_VERSION}+ubuntu22.04_all.deb -O /tmp/zabbix-release.deb

echo "[INFO] Instalando repositório..."
dpkg -i /tmp/zabbix-release.deb
apt update

echo "[INFO] Instalando Zabbix Agent 2..."
apt install -y zabbix-agent2 zabbix-agent2-plugin-*

echo "[INFO] Configurando agente..."
sed -i "s/^Server=.*/Server=${ZBX_SERVER}/" /etc/zabbix/zabbix_agent2.conf 
sed -i "s/^ServerActive=.*/ServerActive=${ZBX_SERVER}/" /etc/zabbix/zabbix_agent2.conf
sed -i "s/^Hostname=.*/Hostname=${ZBX_HOSTNAME}/" /etc/zabbix/zabbix_agent2.conf

echo "[INFO] Habilitando e iniciando serviço..."
systemctl enable zabbix-agent2 --now



echo "[INFO] Status do serviço:"
systemctl status zabbix-agent2

echo "[SUCESSO] Zabbix Agent 2 $ZBX_VERSION instalado e configurado!"
