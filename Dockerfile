# ---------- 第一阶段：Maven 构建 WAR ----------
FROM maven:3.8-eclipse-temurin-11 AS build
WORKDIR /build
COPY pom.xml .
COPY src ./src
COPY web ./web
RUN mvn -q -DskipTests package

# ---------- 第二阶段：Tomcat + MariaDB 运行环境 ----------
FROM tomcat:9.0-jdk11-temurin-jammy
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update \
    && apt-get install -y --no-install-recommends mariadb-server mariadb-client \
    && rm -rf /var/lib/apt/lists/*

# 部署应用为 ROOT（页面里的图片路径都是 /images/... 根路径）
RUN rm -rf /usr/local/tomcat/webapps/*
COPY --from=build /build/target/cookieshop-1.0-SNAPSHOT.war /usr/local/tomcat/webapps/ROOT.war

# 数据库初始化 SQL 与启动脚本
COPY sql/ /docker-init/sql/
COPY docker/start.sh /start.sh
RUN chmod +x /start.sh

ENV PORT=8080
EXPOSE 8080
CMD ["/start.sh"]
