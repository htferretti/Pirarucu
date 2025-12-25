# 🐟 Guia de Instalação do Projeto Pirarucu

Este guia foi criado para facilitar a instalação do projeto em um novo computador.

## 📋 Checklist Pré-Instalação

Antes de começar, certifique-se de ter instalado:

- [ ] **Git** - [Download](https://git-scm.com/downloads)
- [ ] **Java 21** - [Download](https://adoptium.net/)
- [ ] **Maven 3.8+** - [Download](https://maven.apache.org/download.cgi)

## 🔍 Verificar Instalações

Execute estes comandos para verificar se tudo está instalado corretamente:

### Windows (PowerShell)
```powershell
java -version
mvn -version
git --version
```

### Linux/Mac (Terminal)
```bash
java -version
mvn -version
git --version
```

## 📥 Passo 1: Clonar o Repositório

### Windows
```powershell
git clone <URL_DO_SEU_REPOSITORIO> pirarucu
cd pirarucu
```

### Linux/Mac
```bash
git clone <URL_DO_SEU_REPOSITORIO> pirarucu
cd pirarucu
```

## 🔧 Passo 2: Executar Setup Automático

### Windows

1. Abra o PowerShell na pasta do projeto
2. Execute:
   ```powershell
   . .\scripts.ps1
   Setup-Project
   ```

### Linux/Mac

1. Abra o terminal na pasta do projeto
2. Execute:
   ```bash
   chmod +x scripts.sh
   ./scripts.sh setup
   ```

## ✅ Passo 3: Aceitar o EULA

**IMPORTANTE:** Você DEVE aceitar o EULA do Minecraft antes de iniciar o servidor.

1. Navegue até a pasta `pirarucu-server`
2. Abra o arquivo `eula.txt`
3. Mude a linha `eula=false` para `eula=true`
4. Salve o arquivo

## 🚀 Passo 4: Iniciar o Servidor

### Windows
```powershell
. .\scripts.ps1
Start-MinecraftServer
```

### Linux/Mac
```bash
./scripts.sh start
```

## 📝 Comandos Úteis

### Windows (PowerShell)

Carregue os scripts primeiro:
```powershell
. .\scripts.ps1
```

Depois use:
- `Show-Help` - Mostra todos os comandos disponíveis
- `Build-Plugin` - Compila apenas o plugin
- `Deploy-Plugin` - Compila e instala o plugin no servidor
- `Start-MinecraftServer` - Inicia o servidor
- `Clean-Project` - Limpa arquivos de build

### Linux/Mac (Bash)

```bash
./scripts.sh help     # Mostra todos os comandos
./scripts.sh build    # Compila apenas o plugin
./scripts.sh deploy   # Compila e instala o plugin
./scripts.sh start    # Inicia o servidor
./scripts.sh clean    # Limpa arquivos de build
```

## 🔄 Atualizar o Projeto

Para atualizar o projeto com as últimas mudanças do repositório:

```bash
git pull origin main
./scripts.sh deploy  # ou Deploy-Plugin no Windows
```

## 🐛 Solução de Problemas

### "Java não encontrado"
- Verifique se o Java está instalado: `java -version`
- Adicione o Java ao PATH do sistema

### "Maven não encontrado"
- Verifique se o Maven está instalado: `mvn -version`
- Adicione o Maven ao PATH do sistema

### "Erro ao compilar plugin"
- Verifique se você está na pasta correta
- Execute `mvn clean install` manualmente na pasta `pirarucu-plugin`
- Verifique se tem conexão com a internet (Maven precisa baixar dependências)

### "Servidor não inicia"
- Verifique se você aceitou o EULA
- Verifique se a porta 25565 não está em uso
- Veja os logs na pasta `pirarucu-server/logs`

## 📞 Suporte

Se encontrar problemas:

1. Verifique os logs em `pirarucu-server/logs/latest.log`
2. Consulte a documentação do Paper: https://docs.papermc.io/
3. Verifique se todas as dependências estão instaladas corretamente

## 🎉 Pronto!

Se tudo funcionou, você deve ver:
- O plugin compilado em `pirarucu-plugin/target/`
- O plugin instalado em `pirarucu-server/plugins/`
- O servidor iniciando sem erros

Conecte-se ao servidor usando: `localhost:25565` (ou o IP configurado)

---

**Última atualização:** 25 de Dezembro de 2025
