#!/bin/bash
# Script de inicialização do servidor Minecraft Pirarucu

# Configurações
MEMORY_MIN="1G"
MEMORY_MAX="4G"

# Cores
GREEN='\033[0;32m'
CYAN='\033[0;36m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo -e "${CYAN}==================================="
echo -e "   Servidor Minecraft Pirarucu"
echo -e "===================================${NC}"
echo ""

# Verificar se o EULA foi aceito
if ! grep -q "eula=true" eula.txt; then
    echo -e "${RED}ERRO: Você precisa aceitar o EULA do Minecraft!${NC}"
    echo -e "${YELLOW}Edite o arquivo eula.txt e mude 'eula=false' para 'eula=true'${NC}"
    exit 1
fi

# Verificar Java
if ! command -v java &> /dev/null; then
    echo -e "${RED}ERRO: Java não encontrado!${NC}"
    echo -e "${YELLOW}Por favor, instale o Java 21 ou superior${NC}"
    exit 1
fi

echo -e "${GREEN}Iniciando servidor...${NC}"
echo -e "${CYAN}Memória: Min=${MEMORY_MIN} Max=${MEMORY_MAX}${NC}"
echo ""

# Iniciar o servidor
java -Xms${MEMORY_MIN} -Xmx${MEMORY_MAX} \
    -XX:+UseG1GC \
    -XX:+ParallelRefProcEnabled \
    -XX:MaxGCPauseMillis=200 \
    -XX:+UnlockExperimentalVMOptions \
    -XX:+DisableExplicitGC \
    -XX:+AlwaysPreTouch \
    -XX:G1NewSizePercent=30 \
    -XX:G1MaxNewSizePercent=40 \
    -XX:G1HeapRegionSize=8M \
    -XX:G1ReservePercent=20 \
    -XX:G1HeapWastePercent=5 \
    -XX:G1MixedGCCountTarget=4 \
    -XX:InitiatingHeapOccupancyPercent=15 \
    -XX:G1MixedGCLiveThresholdPercent=90 \
    -XX:G1RSetUpdatingPauseTimePercent=5 \
    -XX:SurvivorRatio=32 \
    -XX:+PerfDisableSharedMem \
    -XX:MaxTenuringThreshold=1 \
    -Dusing.aikars.flags=https://mcflags.emc.gs \
    -Daikars.new.flags=true \
    -jar paper.jar --nogui

echo ""
echo -e "${YELLOW}Servidor encerrado.${NC}"
