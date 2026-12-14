# Dockerfile de depart (etat "avant") : volontairement simple, sans durcissement.
# Il tourne en root, n'a pas de HEALTHCHECK et utilise une image de base Ubuntu complete.
FROM eclipse-temurin:21-jre

WORKDIR /app
COPY target/devsecops-project-1.0.0.jar app.jar

EXPOSE 8080
ENTRYPOINT ["java", "-jar", "/app/app.jar"]
