#!/bin/bash
# Instalacao do agente OCS Inventory no Debian/Ubuntu
# Criado por: Danilo Victor
# Procuradoria Geral do Estado de Pernambuco
# Data de criacao: 07/07/2025

# Dados OCS Inventory

Server='http://192.168.70.125/ocsinventory'

# Script para instalar o ocsinventory-agent no Ubuntu 22.04 (jammy)

# Adicionando repositorio OCS a source list LNX

echo " Adicionando chave GPG do repositório..."
curl -fsSL https://deb.ocsinventory-ng.org/pubkey.gpg | gpg --dearmor -o /etc/apt/trusted.gpg.d/ocs-archive-keyring.gpg

echo " Adicionando repositório OCS Inventory..."
echo "deb http://deb.ocsinventory-ng.org/ubuntu/ jammy main" | tee /etc/apt/sources.list.d/ocsinventory.list

echo " Atualizando lista de pacotes..."
apt update

echo " Instalando ocsinventory-agent..."
apt install -y ocsinventory-agent

echo " Instalação concluída com sucesso!"

# Alterando arquivo de configuração ocsinventory-agent.cf

echo " Atualizando arquivo de configuração OCS "

server_ocs="http://192.168.70.125/ocsinventory"
logfile_ocs="/var/log/ocs-inventory-agent.log"

sed -i "s/^tag/tag={hostname}/" /etc/ocsinventory-agent/ocsinventory-agent.cfg
sed -i "s/^server/server=$server_ocs/" /etc/ocsinventory-agent/ocsinventory-agent.cfg
sed -i "s/^logfile/server=$logfile_ocs/" /etc/ocsinventory-agent/ocsinventory-agent.cfg

echo " Arquivo atualizado "

# Habilitar OCS Inventory para executar no início do Boot do S.O

echo " Habilitando OCS Inventory para iniciar com o Boot do S.O "

systemctl enable ocsinventory-agent

#verificando o status

echo " Verificando o Status do Agent OCS Iventory "
systemctl status ocsinventory-agent

echo " Executando Inventário do OCS Iventory "

ocsinventory-agent --server http://192.168.70.125/ocsinventory