# Multi-stage build para otimizar o tamanho da imagem
FROM maven:3.9.4-openjdk-17-slim AS build

# Definir diretório de trabalho
WORKDIR /app

# Copiar arquivos de dependências primeiro (para cache do Maven)
COPY pom.xml .
COPY mvnw .
COPY .mvn .mvn

# Baixar dependências
RUN mvn dependency:go-offline -B

# Copiar código fonte
COPY src ./src

# Build da aplicação
RUN mvn clean package -DskipTests

# Imagem final
FROM openjdk:17-jre-slim

# Instalar dependências necessárias
RUN apt-get update && apt-get install -y \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Criar usuário não-root
RUN groupadd -r appuser && useradd -r -g appuser appuser

# Definir diretório de trabalho
WORKDIR /app

# Copiar JAR da aplicação
COPY --from=build /app/target/*.jar app.jar

# Mudar propriedade para o usuário appuser
RUN chown -R appuser:appuser /app
USER appuser

# Expor porta
EXPOSE 8081

# Configurar variáveis de ambiente padrão
ENV SPRING_DATASOURCE_URL="jdbc:sqlserver://sqlserver:1433;databaseName=TrackZoneDB;encrypt=false;trustServerCertificate=true"
ENV SPRING_DATASOURCE_USERNAME="sa"
ENV SPRING_DATASOURCE_PASSWORD="YourPassword123!"

# Health check
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
    CMD curl -f http://localhost:8081/actuator/health || exit 1

# Comando para executar a aplicação
ENTRYPOINT ["java", "-jar", "app.jar"]
