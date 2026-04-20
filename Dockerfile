FROM maven:3.9.9-eclipse-temurin-21 AS build

WORKDIR /workspace
COPY pom.xml .
COPY aura-core-api/pom.xml aura-core-api/pom.xml
COPY aura-core-service/pom.xml aura-core-service/pom.xml
COPY aura-core-api/src aura-core-api/src
COPY aura-core-service/src aura-core-service/src

RUN mvn -q -DskipTests package

FROM eclipse-temurin:21-jre

WORKDIR /app
COPY --from=build /workspace/aura-core-service/target/aura-core-service-0.1.0-SNAPSHOT.jar app.jar

EXPOSE 8081

ENTRYPOINT ["java", "-jar", "/app/app.jar"]
