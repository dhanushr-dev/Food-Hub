# Stage 1: Build
FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /app
COPY pom.xml .
# Download dependencies first (cached layer)
RUN mvn dependency:resolve -q
COPY src ./src
RUN mvn clean package -DskipTests -q

# Stage 2: Run
FROM eclipse-temurin:17-jre-alpine
WORKDIR /app

# Copy the fat JAR
COPY --from=build /app/target/foodhub.jar ./foodhub.jar

# Render sets PORT env var automatically
ENV PORT=8080
EXPOSE ${PORT}

# Run the embedded Tomcat
CMD ["java", "-jar", "foodhub.jar"]
