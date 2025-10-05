FROM maven:3.9.5-eclipse-temurin-17 AS build
WORKDIR /build
COPY pom.xml .
COPY src ./src

# Configurar Maven con timeouts más largos y reintentos
RUN mvn clean package -DskipTests \
    -Dmaven.wagon.http.retryHandler.count=3 \
    -Dmaven.wagon.httpconnectionManager.ttlSeconds=120 \
    -Dmaven.wagon.http.pool=false

FROM eclipse-temurin:17-jre

LABEL maintainer="aacordov@gmail.com"
LABEL description="Spring Boot Application"

ENV JAVA_OPTS="-Xmx512m -Xms256m"
ENV APP_HOME=/app

RUN groupadd -r appuser && useradd -r -g appuser appuser

WORKDIR $APP_HOME

COPY --from=build /build/target/*.jar app.jar

RUN chown appuser:appuser app.jar

USER appuser

EXPOSE 9090

CMD ["sh", "-c", "java $JAVA_OPTS -jar app.jar"]