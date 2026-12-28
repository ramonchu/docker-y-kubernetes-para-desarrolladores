# Etapa 1: compilar la aplicación
FROM eclipse-temurin:25-jdk AS build
WORKDIR /src
COPY mvnw pom.xml ./
COPY .mvn .mvn
COPY src src
RUN --mount=type=cache,target=/root/.m2 \
    ./mvnw package -DskipTests
RUN java -Djarmode=tools -jar target/*.jar \
    extract --layers --destination extraido

# Etapa 2: la imagen que se ejecuta
FROM eclipse-temurin:25-jre
WORKDIR /app
COPY --from=build /src/extraido/dependencies/ ./
COPY --from=build /src/extraido/spring-boot-loader/ ./
COPY --from=build /src/extraido/snapshot-dependencies/ ./
COPY --from=build /src/extraido/application/ ./
ENTRYPOINT ["java", "-jar", "catalogo-0.0.1-SNAPSHOT.jar"]
