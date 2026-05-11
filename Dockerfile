FROM maven:3.9-eclipse-temurin-17
WORKDIR /app
COPY . .
RUN mvn package -DskipTests -B
EXPOSE 8080
CMD ["java", "-jar", "target/task-management-api-1.0.0.jar"]
