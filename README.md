# 蛋糕工坊 CookieShop

Java Web 课程设计项目：基于 **Servlet 3.1 + JSP + MyBatis + MySQL** 的在线蛋糕商城。

- 🌐 在线展示页（GitHub Pages）：https://yk747.github.io/cookieshop/
- 📦 仓库地址：https://github.com/yk747/cookieshop

## 功能

- **前台**：首页聚合（轮播/分类/热销/新品）、商品列表与搜索、商品详情、购物车、注册/登录/记住我、下单、个人中心
- **后台**（管理员）：商品管理（增删改查）、用户管理（锁定/解锁）、文件上传下载、在线用户统计

## 演示账号

`admin / 123456`

## 本地运行

```bash
# 1. 初始化数据库
mysql -uroot -p --default-character-set=utf8mb4 < sql/cookieshop.sql

# 2. 修改 src/c3p0-config.xml 与 src/mybatis-config.xml 中的数据库连接参数

# 3. 构建 WAR 并部署到 Tomcat 9（或直接在 IDEA 中运行 web 目录）
mvn -DskipTests package
```

也提供了 `Dockerfile` 与 `render.yaml`，可一键部署到支持 Docker 的云平台（如 Render）。
