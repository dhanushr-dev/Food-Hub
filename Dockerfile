# Step 1: Build the Maven shaded JAR
FROM maven:3.9.6-eclipse-temurin-17 AS builder
WORKDIR /app
COPY . .
RUN mvn clean package -DskipTests

# Step 2: Run the application using lightweight JRE
FROM eclipse-temurin:17-jre
WORKDIR /app

# Copy the shaded JAR
COPY --from=builder /app/target/foodhub.jar app.jar

# Expose HTTP port
EXPOSE 8080

# Start the embedded Tomcat server (reads PORT env var automatically)
CMD ["java", "-jar", "app.jar"]
