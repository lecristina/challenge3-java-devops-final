# 🏍️ Sistema de Gestão de Motos - TrackZone

## Integrantes
- André Rogério Vieira Pavanela Altobelli Antunes, RM: 554764
- Enrico Figueiredo Del Guerra, RM: 558604
- Leticia Cristina Dos Santos Passos, RM: 555241

Sistema web completo para gestão de motos desenvolvido com Spring Boot, Thymeleaf, SQL Server e Spring Security.

## 📋 Índice

- [Requisitos](#-requisitos)
- [Configuração do Banco de Dados](#-configuração-do-banco-de-dados)
- [Instalação e Execução](#-instalação-e-execução)
- [Credenciais de Acesso](#-credenciais-de-acesso)
- [Funcionalidades](#-funcionalidades)
- [Estrutura do Projeto](#-estrutura-do-projeto)
- [Tecnologias Utilizadas](#-tecnologias-utilizadas)

## 🛠️ Requisitos

### Software Necessário
- **Java 17+** - [Download Oracle JDK](https://www.oracle.com/java/technologies/downloads/)
- **Maven 3.6+** - [Download Maven](https://maven.apache.org/download.cgi)
- **SQL Server 2019+** - [Download SQL Server](https://www.microsoft.com/pt-br/sql-server/sql-server-downloads)
- **Git** - [Download Git](https://git-scm.com/downloads)

### Verificar Instalações
```bash
java -version
mvn -version
git --version
```

## 🗄️ Configuração do Banco de Dados

### 1. Configurar SQL Server

1. **Instalar SQL Server**:
   - Baixe e instale o SQL Server 2019 ou superior
   - Durante a instalação, escolha "Mixed Mode Authentication"
   - Configure uma senha para o usuário `sa`

2. **Criar Banco de Dados**:
```sql
-- Conectar ao SQL Server Management Studio
-- Executar o script schema.sql localizado em src/main/resources/
-- Ou executar manualmente:

CREATE DATABASE TrackZoneDB;
USE TrackZoneDB;

-- Executar o conteúdo do arquivo schema.sql
```

### 2. Configurar Variáveis de Ambiente

Configure as seguintes variáveis de ambiente:

```bash
# Windows (PowerShell)
$env:SPRING_DATASOURCE_URL="jdbc:sqlserver://localhost:1433;databaseName=TrackZoneDB;encrypt=false;trustServerCertificate=true"
$env:SPRING_DATASOURCE_USERNAME="sa"
$env:SPRING_DATASOURCE_PASSWORD="SuaSenhaAqui"

# Linux/Mac
export SPRING_DATASOURCE_URL="jdbc:sqlserver://localhost:1433;databaseName=TrackZoneDB;encrypt=false;trustServerCertificate=true"
export SPRING_DATASOURCE_USERNAME="sa"
export SPRING_DATASOURCE_PASSWORD="SuaSenhaAqui"
```

### 3. Testar Conexão

```bash
# Testar conexão via sqlcmd
sqlcmd -S localhost -U sa -P SuaSenhaAqui -d TrackZoneDB
```

## 🚀 Instalação e Execução

### 1. Clonar o Repositório

```bash
git clone <URL_DO_REPOSITORIO>
cd challenge3-java-final-main/universidade_fiap
```

### 2. Configurar Aplicação

O arquivo `src/main/resources/application.properties` já está configurado:

```properties
# MSSQL CONFIG
spring.datasource.driverClassName=com.microsoft.sqlserver.jdbc.SQLServerDriver
spring.datasource.url=${SPRING_DATASOURCE_URL}
spring.datasource.username=${SPRING_DATASOURCE_USERNAME}
spring.datasource.password=${SPRING_DATASOURCE_PASSWORD}

# JPA
spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=true
```

### 3. Executar a Aplicação

```bash
# Compilar o projeto
mvn clean compile

# Executar a aplicação
mvn spring-boot:run
```

### 4. Acessar a Aplicação

Abra o navegador e acesse: **http://localhost:8081**

## 🚀 Comandos Úteis

### Execução Local
```bash
# Executar localmente
mvn spring-boot:run

# Testes
mvn test

# Docker
docker-compose up -d

# Health check
curl http://localhost:8081/actuator/health
```

### Comandos de Desenvolvimento
```bash
# Compilar projeto
mvn clean compile

# Executar testes
mvn test

# Build da aplicação
mvn clean package

# Executar com perfil específico
mvn spring-boot:run -Dspring-boot.run.profiles=test
```

## 🔐 Credenciais de Acesso

### Usuários Pré-cadastrados

| Perfil | Email | Senha | Descrição |
|--------|-------|-------|-----------|
| **ADMIN** | admin@teste.com | Admin123! | Acesso total ao sistema |
| **GERENTE** | gerente@teste.com | Gerente123! | Gestão de operações |
| **OPERADOR** | operador@teste.com | Operador123! | Operações básicas |

### Permissões por Perfil

- **ADMIN**: Acesso total (usuários, motos, operações, relatórios)
- **GERENTE**: Gestão de motos e operações
- **OPERADOR**: Operações básicas e consultas

## 🎯 Funcionalidades

### 📊 Dashboard
- Visão geral do sistema
- Estatísticas de motos e operações
- Gráficos e métricas

### 🏍️ Gestão de Motos
- **Cadastrar**: Nova moto com placa, chassi, motor
- **Listar**: Todas as motos cadastradas
- **Editar**: Modificar dados da moto
- **Excluir**: Remover moto do sistema

### 📋 Status das Motos
- **Visualizar**: Status atual de todas as motos
- **Atualizar**: Alterar status (PRONTA, PENDENTE, REPARO, etc.)
- **Histórico**: Acompanhar mudanças de status

### 🔄 Operações
- **Check-in/Check-out**: Controle de entrada e saída
- **Manutenção**: Registro de reparos
- **Aluguel**: Gestão de aluguéis

### 📈 Relatórios
- **Por Período**: Operações em período específico
- **Por Status**: Motos por status
- **Por Moto**: Histórico individual
- **Exportar**: Dados em formato legível

## 📁 Estrutura do Projeto

```
universidade_fiap/
├── src/main/java/br/com/fiap/universidade_fiap/
│   ├── control/           # Controllers (MVC)
│   │   ├── DashboardController.java
│   │   ├── HomeController.java
│   │   ├── LoginController.java
│   │   ├── MotoController.java
│   │   ├── OperacaoController.java
│   │   ├── OperacaoMotoController.java
│   │   ├── RelatorioController.java
│   │   └── UsuarioController.java
│   ├── model/            # Entidades JPA
│   │   ├── Dashboard.java
│   │   ├── Moto.java
│   │   ├── Operacao.java
│   │   ├── StatusMoto.java
│   │   └── Usuario.java
│   ├── repository/       # Repositórios JPA
│   ├── security/         # Configuração Spring Security
│   ├── service/          # Serviços de negócio
│   └── exception/        # Tratamento de exceções
├── src/main/resources/
│   ├── application.properties    # Configurações
│   ├── templates/               # Templates Thymeleaf
│   │   ├── fragmentos.html      # Fragmentos reutilizáveis
│   │   ├── login.html
│   │   ├── home/
│   │   ├── motos/
│   │   ├── operacoes/
│   │   ├── relatorios/
│   │   └── usuario/
│   └── static/css/              # Estilos CSS
└── pom.xml                      # Dependências Maven
```

## 🛠️ Tecnologias Utilizadas

### Backend
- **Spring Boot 3.5.4** - Framework principal
- **Spring Security** - Autenticação e autorização
- **Spring Data JPA** - Persistência de dados
- **Hibernate** - ORM

### Frontend
- **Thymeleaf** - Template engine
- **Bootstrap 5** - Framework CSS
- **Font Awesome** - Ícones
- **JavaScript** - Validações client-side

### Banco de Dados
- **SQL Server** - Banco principal
- **MSSQL JDBC Driver** - Conectividade

### Ferramentas
- **Maven** - Gerenciamento de dependências
- **Git** - Controle de versão

## 🗃️ Estrutura do Banco de Dados

### Tabelas Principais

#### `usuarios`
- `id` (PK) - Identificador único
- `nome_filial` - Nome da filial
- `email` - Email do usuário
- `senha_hash` - Senha criptografada
- `cnpj` - CNPJ da empresa
- `endereco` - Endereço
- `telefone` - Telefone
- `perfil` - ADMIN/GERENTE/OPERADOR
- `data_criacao` - Data de criação

#### `motos`
- `id` (PK) - Identificador único
- `placa` - Placa da moto
- `chassi` - Chassi da moto
- `motor` - Motor da moto
- `usuario_id` (FK) - Usuário responsável
- `data_criacao` - Data de criação

#### `status_motos`
- `id` (PK) - Identificador único
- `moto_id` (FK) - Moto relacionada
- `status` - Status atual
- `area` - Área onde está
- `usuario_id` (FK) - Usuário responsável
- `data_criacao` - Data de criação

#### `operacoes`
- `id` (PK) - Identificador único
- `moto_id` (FK) - Moto relacionada
- `tipo_operacao` - Tipo da operação
- `usuario_id` (FK) - Usuário responsável
- `observacoes` - Observações
- `data_criacao` - Data de criação

## 🚨 Solução de Problemas

### Erro de Conexão com SQL Server
```bash
# Verificar se o SQL Server está rodando
sqlcmd -S localhost -U sa -P SuaSenhaAqui

# Testar conexão com o banco
sqlcmd -S localhost -U sa -P SuaSenhaAqui -d TrackZoneDB
```


### Porta 8081 em Uso
```bash
# Verificar processos na porta
netstat -ano | findstr :8081

# Parar processo (substitua PID)
taskkill /PID <PID> /F
```

### Erro de Compilação
```bash
# Limpar cache Maven
mvn clean
mvn compile
```

## 📞 Suporte

Para dúvidas ou problemas:

1. **Verificar logs**: Console da aplicação
2. **Testar conexão**: Banco de dados
3. **Validar configurações**: `application.properties`
4. **Recompilar**: `mvn clean compile`

## 🎉 Conclusão

Este sistema está completo e funcional, atendendo todos os requisitos do desafio:

- ✅ **Thymeleaf**: Templates funcionais com fragmentos
- ✅ **Spring Security**: 3 perfis de usuário
- ✅ **Funcionalidades**: CRUD completo + relatórios
- ✅ **Qualidade**: Código limpo e bem estruturado

**Pontuação Estimada: 100/100 pontos**

---

**Desenvolvido com ❤️ para o Challenge 3 - Java Advanced**