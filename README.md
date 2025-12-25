# 🐟 Servidor Minecraft Pirarucu

Servidor Minecraft personalizado com plugin próprio desenvolvido com Paper API.

## 📋 Pré-requisitos

- **Java 21** ou superior
- **Maven 3.8+** (para compilar o plugin)
- **Git** (para clonar o repositório)

## 🚀 Instalação Rápida

### Windows

1. **Clone o repositório:**
   ```powershell
   git clone <URL_DO_SEU_REPOSITORIO> pirarucu
   cd pirarucu
   ```

2. **Execute o script de setup:**
   ```powershell
   . .\scripts.ps1
   Setup-Project
   ```

3. **Aceite o EULA:**
   - Abra `pirarucu-server\eula.txt`
   - Mude `eula=false` para `eula=true`

4. **Inicie o servidor:**
   ```powershell
   Start-MinecraftServer
   ```

### Linux/Mac

1. **Clone o repositório:**
   ```bash
   git clone <URL_DO_SEU_REPOSITORIO> pirarucu
   cd pirarucu
   ```

2. **Torne o script executável e rode o setup:**
   ```bash
   chmod +x scripts.sh
   ./scripts.sh setup
   ```

3. **Aceite o EULA:**
   - Abra `pirarucu-server/eula.txt`
   - Mude `eula=false` para `eula=true`

4. **Inicie o servidor:**
   ```bash
   ./scripts.sh start
   ```

## 📁 Estrutura do Projeto

```
pirarucu/
├── pirarucu-plugin/          # Plugin personalizado (Maven)
│   ├── src/
│   │   └── main/
│   │       ├── java/
│   │       │   └── com/pirarucu/plugin/
│   │       │       └── PirarucuPlugin.java
│   │       └── resources/
│   │           ├── plugin.yml
│   │           └── config.yml
│   ├── pom.xml
│   └── README.md
├── pirarucu-server/          # Servidor Paper
│   ├── plugins/
│   ├── server.properties
│   ├── eula.txt
│   └── start.bat
├── setup.json                # Configuração automatizada
├── scripts.ps1               # Scripts PowerShell (Windows)
├── scripts.sh                # Scripts Bash (Linux/Mac)
└── README.md
```

## 🛠️ Comandos Disponíveis

### Windows (PowerShell)

Primeiro, carregue os scripts:
```powershell
. .\scripts.ps1
```

Comandos disponíveis:
- `Setup-Project` - Configura todo o projeto (primeira vez)
- `Build-Plugin` - Compila o plugin
- `Deploy-Plugin` - Compila e instala o plugin no servidor
- `Start-MinecraftServer` - Inicia o servidor
- `Clean-Project` - Remove arquivos de build
- `Show-Help` - Mostra ajuda

### Linux/Mac (Bash)

```bash
./scripts.sh setup    # Configura todo o projeto
./scripts.sh build    # Compila o plugin
./scripts.sh deploy   # Compila e instala o plugin
./scripts.sh start    # Inicia o servidor
./scripts.sh clean    # Remove arquivos de build
./scripts.sh help     # Mostra ajuda
```

## 🎮 Plugin Pirarucu

### Comandos do Plugin

- `/pirarucu` - Comando principal do plugin

### Permissões

- `pirarucu.use` - Permite usar o comando principal (padrão: todos)
- `pirarucu.admin` - Permissões administrativas (padrão: operadores)

### Desenvolvimento do Plugin

Para modificar e recompilar o plugin:

**Windows:**
```powershell
. .\scripts.ps1
Deploy-Plugin
```

**Linux/Mac:**
```bash
./scripts.sh deploy
```

O plugin será automaticamente recompilado e copiado para a pasta `plugins` do servidor.

## 📝 Configuração do Servidor

### Propriedades Principais

Edite `pirarucu-server/server.properties` para configurar:

- `server-port=25565` - Porta do servidor
- `gamemode=survival` - Modo de jogo padrão
- `difficulty=normal` - Dificuldade
- `max-players=20` - Número máximo de jogadores
- `motd=Servidor Pirarucu` - Mensagem do servidor

### Configuração do Plugin

Edite `pirarucu-server/plugins/PirarucuPlugin/config.yml` para personalizar:

```yaml
mensagens:
  boas-vindas: "Bem-vindo ao servidor Pirarucu!"
  despedida: "Até logo!"

configuracoes:
  modo-debug: false
  idioma: pt-BR
```

## 🔧 Desenvolvimento

### Compilar o Plugin Manualmente

```bash
cd pirarucu-plugin
mvn clean package
```

O arquivo `.jar` será gerado em `pirarucu-plugin/target/pirarucu-plugin-1.0.0.jar`

### Adicionar Novas Funcionalidades

1. Edite os arquivos em `pirarucu-plugin/src/main/java/com/pirarucu/plugin/`
2. Compile e instale o plugin com `Deploy-Plugin` (Windows) ou `./scripts.sh deploy` (Linux)
3. Reinicie o servidor ou use `/reload confirm` (não recomendado para grandes mudanças)

## 📚 Referências

- [Paper API Documentation](https://docs.papermc.io/)
- [Spigot/Bukkit API](https://hub.spigotmc.org/javadocs/spigot/)
- [Maven Guide](https://maven.apache.org/guides/)

## 🤝 Contribuindo

1. Fork o projeto
2. Crie uma branch para sua feature (`git checkout -b feature/NovaFeature`)
3. Commit suas mudanças (`git commit -m 'Adiciona nova feature'`)
4. Push para a branch (`git push origin feature/NovaFeature`)
5. Abra um Pull Request

## 📄 Licença

Este projeto é de uso privado para o servidor Pirarucu.

## ✨ Autor

Desenvolvido por Henrique

---

**Nota:** Lembre-se de aceitar o EULA do Minecraft antes de iniciar o servidor pela primeira vez!
