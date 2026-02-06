#stage1 -building jar (java runtime file) using maven
FROM maven:3.8.3-openjdk-17 AS builder


WORKDIR /app

COPY . /app 

# creating jar file
RUN mvn clean install -DskipTests=true

# stage2 - execute jar file made in stage1
FROM eclipse-temurin:17-jre-alpine
WORKDIR /app
COPY --from=builder /app/target/*.jar /app/expenseapp.jar

CMD ["java","-jar","expenseapp.jar"]
