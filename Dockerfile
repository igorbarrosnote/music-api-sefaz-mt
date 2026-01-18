FROM eclipse-temurin:17-jdk-alpine AS build

WORKDIR /app

# Copiar arquivos Maven primeiro (cache de dependências)
COPY pom.xml .
RUN apk add --no-cache maven && \
    mvn dependency:go-offline -B

# Copiar código fonte
COPY src ./src

# Build do JAR
RUN mvn clean package -DskipTests

# Stage de produção (JRE mais leve)
FROM eclipse-temurin:17-jre-alpine

WORKDIR /app

# Copiar JAR do stage anterior
COPY --from=build /app/target/*.jar app.jar

# Health check
HEALTHCHECK --interval=30s --timeout=10s --start-period=5s --retries=3 \
  CMD curl -f http://localhost:8080/actuator/health || exit 1

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "app.jar"]