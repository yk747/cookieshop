#!/bin/bash
set -e

# ---------- 1. 初始化并启动 MariaDB ----------
if [ ! -d /var/lib/mysql/mysql ]; then
  mariadb-install-db --user=mysql --datadir=/var/lib/mysql --auth-root-authentication-method=normal > /dev/null 2>&1 || true
fi
mkdir -p /run/mysqld
chown -R mysql:mysql /var/lib/mysql /run/mysqld

mysqld_safe --user=mysql \
  --skip-name-resolve \
  --bind-address=127.0.0.1 \
  --innodb-buffer-pool-size=32M \
  --key-buffer-size=8M \
  --performance-schema=OFF \
  --character-set-server=utf8mb4 \
  --collation-server=utf8mb4_general_ci \
  > /var/log/mysqld_safe.log 2>&1 &

for i in $(seq 1 60); do
  if mysqladmin ping --silent > /dev/null 2>&1; then break; fi
  sleep 1
done

# 统一用 root/snnyzyxy 连接（与 src/c3p0-config.xml、src/mybatis-config.xml 一致）
run_mysql() {
  if mysql -uroot -psnnyzyxy -e "SELECT 1" > /dev/null 2>&1; then
    mysql -uroot -psnnyzyxy "$@"
  else
    mysql -uroot "$@"
  fi
}

run_mysql <<SQL
ALTER USER IF EXISTS 'root'@'localhost' IDENTIFIED BY 'snnyzyxy';
CREATE USER IF NOT EXISTS 'root'@'127.0.0.1' IDENTIFIED BY 'snnyzyxy';
GRANT ALL PRIVILEGES ON *.* TO 'root'@'127.0.0.1' WITH GRANT OPTION;
FLUSH PRIVILEGES;
SQL

# 首次启动时导入初始数据
if ! run_mysql -e "USE cookieshop" > /dev/null 2>&1; then
  run_mysql --default-character-set=utf8mb4 < /docker-init/sql/cookieshop.sql
fi

# ---------- 2. 启动 Tomcat ----------
TOMCAT_PORT="${PORT:-8080}"
sed -i "s/port=\"8080\"/port=\"${TOMCAT_PORT}\"/g" /usr/local/tomcat/conf/server.xml

export JAVA_OPTS="${JAVA_OPTS} -Xms64m -Xmx224m -XX:MaxMetaspaceSize=128m -Djava.awt.headless=true"
exec /usr/local/tomcat/bin/catalina.sh run
