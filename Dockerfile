# ---- Base image ----
FROM eclipse-temurin:17-jdk-alpine

# ---- Working directory ----
WORKDIR /app

# ---- Copy everything ----
COPY . .

# ---- Build the app ----
RUN ./mvnw clean package -DskipTests || mvn clean package -DskipTests

# ---- Expose Spring Boot’s port ----
EXPOSE 8080

# ---- Run the app ----
CMD ["java", "-jar", "target/demo-0.0.1-SNAPSHOT.jar"]
