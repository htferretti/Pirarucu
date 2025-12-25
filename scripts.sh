#!/bin/bash
# ===================================
# SCRIPTS BASH - PROJETO PIRARUCU
# ===================================

# Cores
GREEN='\033[0;32m'
CYAN='\033[0;36m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Função para compilar o plugin
build_plugin() {
    echo -e "${CYAN}Compilando plugin...${NC}"
    cd pirarucu-plugin
    mvn clean package
    cd ..
    echo -e "${GREEN}Plugin compilado com sucesso!${NC}"
}

# Função para copiar o plugin para o servidor
deploy_plugin() {
    echo -e "${CYAN}Compilando e instalando plugin no servidor...${NC}"
    cd pirarucu-plugin
    mvn clean package
    
    if [ $? -eq 0 ]; then
        cp target/pirarucu-plugin-1.0.0.jar ../pirarucu-server/plugins/
        cd ..
        echo -e "${GREEN}Plugin instalado com sucesso!${NC}"
    else
        cd ..
        echo -e "${RED}Erro ao compilar o plugin!${NC}"
    fi
}

# Função para iniciar o servidor
start_server() {
    echo -e "${CYAN}Iniciando servidor Minecraft...${NC}"
    cd pirarucu-server
    ./start.sh
    cd ..
}

# Função para setup completo
setup_project() {
    echo -e "${YELLOW}Configurando projeto Pirarucu...${NC}"
    echo ""
    
    # Verificar Java
    echo -e "${CYAN}Verificando Java...${NC}"
    java -version
    
    # Verificar Maven
    echo -e "\n${CYAN}Verificando Maven...${NC}"
    mvn -version
    
    echo -e "\n${CYAN}Compilando plugin...${NC}"
    build_plugin
    
    echo -e "\n${CYAN}Copiando plugin para o servidor...${NC}"
    cp pirarucu-plugin/target/pirarucu-plugin-1.0.0.jar pirarucu-server/plugins/
    
    echo -e "\n${GREEN}=================================="
    echo -e "Setup concluído com sucesso!"
    echo -e "==================================${NC}"
    echo -e "\n${YELLOW}Para iniciar o servidor, execute:${NC}"
    echo -e "  ./scripts.sh start"
    echo -e "\n${YELLOW}Ou navegue até pirarucu-server e execute ./start.sh${NC}"
}

# Função para limpar builds
clean_project() {
    echo -e "${CYAN}Limpando arquivos de build...${NC}"
    if [ -d "pirarucu-plugin/target" ]; then
        rm -rf pirarucu-plugin/target
        echo -e "${GREEN}Arquivos de build removidos!${NC}"
    else
        echo -e "${YELLOW}Nenhum arquivo de build encontrado.${NC}"
    fi
}

# Função para mostrar ajuda
show_help() {
    echo -e "\n${CYAN}=================================="
    echo -e "COMANDOS DISPONÍVEIS"
    echo -e "==================================${NC}"
    echo ""
    echo -e "${GREEN}./scripts.sh setup${NC}"
    echo -e "  Configura todo o projeto (primeira vez)"
    echo ""
    echo -e "${GREEN}./scripts.sh build${NC}"
    echo -e "  Compila o plugin"
    echo ""
    echo -e "${GREEN}./scripts.sh deploy${NC}"
    echo -e "  Compila e copia o plugin para o servidor"
    echo ""
    echo -e "${GREEN}./scripts.sh start${NC}"
    echo -e "  Inicia o servidor Minecraft"
    echo ""
    echo -e "${GREEN}./scripts.sh clean${NC}"
    echo -e "  Remove arquivos de build"
    echo ""
    echo -e "${GREEN}./scripts.sh help${NC}"
    echo -e "  Mostra esta ajuda"
    echo ""
}

# Menu principal
case "$1" in
    setup)
        setup_project
        ;;
    build)
        build_plugin
        ;;
    deploy)
        deploy_plugin
        ;;
    start)
        start_server
        ;;
    clean)
        clean_project
        ;;
    help)
        show_help
        ;;
    *)
        echo -e "${RED}Comando inválido!${NC}"
        show_help
        ;;
esac
