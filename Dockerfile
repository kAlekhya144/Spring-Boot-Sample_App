FROM maven:3.9.9-eclipse-temurin-8 AS builder
WORKDIR /app
COPY src ./src
COPY pom.xml .
RUN mvn dependency:go-offline
RUN mvn clean package -DskipTests

FROM openjdk:8-jre-alpine
WORKDIR /app
#COPY --from=builder /app/target/spring-boot-starter-parent-2.0.2.RELEASE.jar .
COPY --from=builder /app/target/spring-boot-sample-actuator-2.0.2.jar .
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "spring-boot-sample-actuator-2.0.2.jar"]

