# Pirarucu Plugin

Plugin personalizado para o servidor Minecraft Pirarucu.

## Estrutura do Projeto

Este plugin foi criado usando Maven e Paper API.

## Compilar o Plugin

Para compilar o plugin, execute:

```bash
mvn clean package
```

O arquivo `.jar` será gerado em `target/pirarucu-plugin-1.0.0.jar`

## Instalação

1. Compile o plugin usando Maven
2. Copie o arquivo `.jar` da pasta `target` para a pasta `plugins` do servidor
3. Reinicie o servidor

## Comandos

- `/pirarucu` - Comando principal do plugin

## Permissões

- `pirarucu.use` - Permite usar o comando principal (padrão: todos)
- `pirarucu.admin` - Permissões administrativas (padrão: operadores)

## Desenvolvimento

### Requisitos

- Java 21
- Maven 3.8+
- Paper 1.21.4

### Estrutura de Pastas

```
pirarucu-plugin/
├── pom.xml
├── src/
│   └── main/
│       ├── java/
│       │   └── com/
│       │       └── pirarucu/
│       │           └── plugin/
│       │               └── PirarucuPlugin.java
│       └── resources/
│           ├── plugin.yml
│           └── config.yml
└── target/
```
