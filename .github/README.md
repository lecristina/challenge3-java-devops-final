# 🚀 GitHub Actions CI/CD

Este projeto está configurado com GitHub Actions para automação de CI/CD.

## 📋 Workflows Disponíveis

### 🔄 CI Pipeline (`.github/workflows/ci.yml`)

**Triggers:**
- Push para branches `main` e `develop`
- Pull requests para `main`

**Jobs:**

1. **Test Job:**
   - ✅ Setup Java 17
   - ✅ Cache Maven dependencies
   - ✅ SQL Server container (teste)
   - ✅ Execução de testes
   - ✅ Build da aplicação
   - ✅ Upload de artifacts

2. **Build Job:**
   - ✅ Build final da aplicação
   - ✅ Upload do JAR

## 🛠️ Configuração do Ambiente

### Variáveis de Ambiente Necessárias

Para execução local ou deployment, configure:

```bash
# SQL Server
SPRING_DATASOURCE_URL=jdbc:sqlserver://localhost:1433;databaseName=TrackZoneDB;encrypt=false;trustServerCertificate=true
SPRING_DATASOURCE_USERNAME=sa
SPRING_DATASOURCE_PASSWORD=SuaSenhaAqui
```

### Docker Support

O projeto inclui:
- ✅ `Dockerfile` otimizado (multi-stage build)
- ✅ `docker-compose.yml` com SQL Server
- ✅ Health checks configurados

## 🧪 Testes

### Tipos de Teste

1. **Unit Tests:** Testes unitários com JUnit 5
2. **Integration Tests:** Testes de integração com SQL Server
3. **Security Tests:** Testes de segurança com Spring Security Test

### Executar Testes Localmente

```bash
# Todos os testes (requer SQL Server rodando)
mvn test

# Apenas testes unitários
mvn test -Dtest="*Test"

# Apenas testes de integração
mvn test -Dtest="*IT"

# Testes com perfil específico
mvn test -Dspring.profiles.active=test
```

## 📊 Monitoramento

### Health Checks

- **Endpoint:** `/actuator/health`
- **Status:** UP/DOWN
- **Detalhes:** Database, disk space, etc.

### Logs

- **Nível:** INFO (produção), DEBUG (desenvolvimento)
- **Formato:** JSON (produção), texto (desenvolvimento)

## 🚀 Deploy

### Opções de Deploy

1. **Docker Compose:**
   ```bash
   docker-compose up -d
   ```

2. **Docker:**
   ```bash
   docker build -t trackzone-app .
   docker run -p 8081:8081 trackzone-app
   ```

3. **JAR:**
   ```bash
   java -jar target/universidade_fiap-0.0.1-SNAPSHOT.jar
   ```

## 🔧 Troubleshooting

### Problemas Comuns

1. **SQL Server não conecta:**
   - Verificar se o SQL Server está rodando
   - Verificar credenciais
   - Verificar firewall/porta 1433

2. **Testes falham:**
   - Verificar se o SQL Server está rodando
   - Verificar se as variáveis de ambiente estão configuradas
   - Verificar se as dependências estão corretas

3. **Build falha:**
   - Verificar se o Java 17 está instalado
   - Verificar se o Maven está configurado

### Logs Úteis

```bash
# Ver logs da aplicação
docker logs trackzone-app

# Ver logs do SQL Server
docker logs trackzone-sqlserver

# Verificar saúde da aplicação
curl http://localhost:8081/actuator/health
```

## 📈 Métricas

### Cobertura de Testes

- **Target:** > 80%
- **Relatório:** `target/site/jacoco/index.html`

### Performance

- **Startup Time:** < 30s
- **Memory Usage:** < 512MB
- **Response Time:** < 200ms

## 🔐 Segurança

### Configurações de Segurança

- ✅ Spring Security configurado
- ✅ CORS habilitado
- ✅ CSRF protection
- ✅ SQL Injection protection (JPA)
- ✅ XSS protection (Thymeleaf)

### Secrets

Nunca commite:
- ❌ Senhas de banco
- ❌ Chaves de API
- ❌ Certificados
- ❌ Tokens de acesso

Use variáveis de ambiente ou secrets do GitHub.
