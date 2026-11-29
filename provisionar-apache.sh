#!/bin/bash

# =============================================================================
# Script de Provisionamento - Servidor Web Apache (IaC)
# Formação Linux Fundamentals - DIO
# =============================================================================
# Este script provisiona automaticamente um servidor web Apache com uma
# aplicação estática, demonstrando o conceito de Infraestrutura como Código.
# =============================================================================

set -e  # Para execução se houver erro

echo "=== Iniciando provisionamento do Servidor Web Apache ==="

# 1. Atualizar repositórios de pacotes
echo "[1/6] Atualizando cache de pacotes..."
apt update -y

# 2. Instalar Apache2 e unzip
echo "[2/6] Instalando Apache2 e unzip..."
apt install apache2 unzip -y

# 3. Baixar aplicação do GitHub (site estático da DIO)
echo "[3/6] Baixando aplicação do GitHub..."
cd /tmp
wget -q https://github.com/denilsonbonatti/linux-site-dio/archive/refs/heads/main.zip

# 4. Descompactar aplicação
echo "[4/6] Descompactando aplicação..."
unzip -q main.zip

# 5. Deploy: copiar arquivos para diretório do Apache
echo "[5/6] Realizando deploy da aplicação..."
cp -R linux-site-dio-main/* /var/www/html/

# 6. Reiniciar Apache para aplicar mudanças
echo "[6/6] Reiniciando Apache..."
systemctl restart apache2

# Verificação final
echo ""
echo "=== Provisionamento concluído com sucesso! ==="
echo "Status do Apache:"
systemctl status apache2 --no-pager -l
echo ""
echo "Acesse no navegador: http://$(hostname -I | awk '{print $1}')"
echo "================================================="