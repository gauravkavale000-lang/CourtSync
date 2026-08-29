FROM eclipse-temurin:21-jdk AS build
WORKDIR /app
COPY . .
RUN chmod +x mvnw && ./mvnw clean package -DskipTests

FROM eclipse-temurin:21-jre
WORKDIR /app
COPY --from=build /app/target/home-0.0.1-SNAPSHOT.war app.war
EXPOSE 8080
ENV PORT=8080
ENTRYPOINT ["java", "-jar", "app.war"]
