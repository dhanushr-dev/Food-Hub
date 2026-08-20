# Step 1: Build the Maven WAR file
FROM maven:3.9.6-eclipse-temurin-17 AS builder
WORKDIR /app
COPY . .
RUN mvn clean package -DskipTests

# Step 2: Run the web application using official Tomcat 10.1
FROM tomcat:10.1-jdk17-temurin
WORKDIR /usr/local/tomcat

# Remove default ROOT application to deploy ours at root context
RUN rm -rf webapps/ROOT

# Copy the packaged WAR file as ROOT.war so it serves directly at the root URL (/)
COPY --from=builder /app/target/foodhub.war webapps/ROOT.war

# Expose HTTP port
EXPOSE 8080

# Dynamically bind Tomcat port to Railway's assigned $PORT env var and start server
CMD ["sh", "-c", "sed -i 's/port=\"8080\"/port=\"'\"${PORT:-8080}\"'/g' conf/server.xml && catalina.sh run"]
