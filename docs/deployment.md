# CineVault 生产环境部署指南

## 目录

1. [前置依赖](#1-前置依赖)
2. [数据库初始化](#2-数据库初始化)
3. [后端配置与启动](#3-后端配置与启动)
4. [前端构建与部署](#4-前端构建与部署)
5. [Nginx 配置](#5-nginx-配置)
6. [防火墙与端口配置](#6-防火墙与端口配置)
7. [常见问题排查](#7-常见问题排查)

---

## 1. 前置依赖

### 1.1 系统要求

| 组件        | 最低版本   | 推荐版本     | 用途                    |
|------------|-----------|-------------|------------------------|
| Java JDK   | 17        | 17 LTS      | SpringBoot 3.3 运行环境 |
| Node.js    | 18        | 20 LTS      | Vue 前端构建             |
| MySQL      | 8.0       | 8.0+        | 主数据库                 |
| Redis      | 6.0       | 7.0+        | 缓存 / Session          |
| RabbitMQ   | 3.9       | 3.12+       | 消息队列                 |
| Nginx      | 1.20      | 1.24+       | 反向代理 / 静态文件服务   |
| Maven      | 3.8       | 3.9+        | 后端构建（或使用 mvnw）   |
| pnpm       | 8.0       | 9.0+        | 前端包管理                |

### 1.2 安装指南 (Linux / Ubuntu 22.04)

```bash
# ---- 更新系统 ----
sudo apt update && sudo apt upgrade -y

# ---- Java 17 ----
sudo apt install openjdk-17-jdk -y
java -version

# ---- MySQL 8.0 ----
sudo apt install mysql-server-8.0 -y
sudo systemctl enable mysql
sudo systemctl start mysql
# 初始化安全配置
sudo mysql_secure_installation

# ---- Redis ----
sudo apt install redis-server -y
sudo systemctl enable redis-server
sudo systemctl start redis-server
redis-cli ping   # 应返回 PONG

# ---- RabbitMQ ----
curl -fsSL https://packages.rabbitmq.com/rabbitmq-signing-key-public.asc | sudo apt-key add -
sudo apt install rabbitmq-server -y
sudo systemctl enable rabbitmq-server
sudo systemctl start rabbitmq-server
sudo rabbitmqctl status

# ---- Nginx ----
sudo apt install nginx -y
sudo systemctl enable nginx
sudo systemctl start nginx

# ---- Node.js (via nvm recommended) ----
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.7/install.sh | bash
source ~/.bashrc
nvm install 20
nvm use 20

# ---- pnpm ----
npm install -g pnpm

# ---- Maven (optional, mvnw bundled with project) ----
sudo apt install maven -y
```

### 1.3 安装指南 (CentOS / RHEL 8+)

```bash
# ---- Java 17 ----
sudo dnf install java-17-openjdk-devel -y

# ---- MySQL 8.0 ----
sudo dnf install mysql-server -y
sudo systemctl enable mysqld
sudo systemctl start mysqld
# 获取临时密码
sudo grep 'temporary password' /var/log/mysqld.log
sudo mysql_secure_installation

# ---- Redis ----
sudo dnf install redis -y
sudo systemctl enable redis
sudo systemctl start redis

# ---- RabbitMQ ----
sudo dnf install rabbitmq-server -y
sudo systemctl enable rabbitmq-server
sudo systemctl start rabbitmq-server

# ---- Nginx ----
sudo dnf install nginx -y
sudo systemctl enable nginx
sudo systemctl start nginx

# ---- Node.js 20 ----
curl -fsSL https://rpm.nodesource.com/setup_20.x | sudo bash -
sudo dnf install nodejs -y
npm install -g pnpm
```

---

## 2. 数据库初始化

### 2.1 创建数据库和用户

```bash
# 登录 MySQL
mysql -u root -p

# 在 MySQL 中执行：
CREATE DATABASE IF NOT EXISTS cinevault
    DEFAULT CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

# 创建项目专用用户（可选，生产环境推荐）
CREATE USER IF NOT EXISTS 'cinevault'@'localhost' IDENTIFIED BY 'your-strong-password';
GRANT ALL PRIVILEGES ON cinevault.* TO 'cinevault'@'localhost';
FLUSH PRIVILEGES;

EXIT;
```

### 2.2 导入 schema 和 seed 数据

```bash
# 进入项目目录
cd /path/to/cinevault

# 导入 DDL schema（建表）
mysql -u root -p cinevault < server/sql/schema.sql

# 导入种子数据（角色、权限、测试数据）
mysql -u root -p cinevault < server/sql/seed.sql
```

> **注意**：`schema.sql` 已包含 `CREATE DATABASE IF NOT EXISTS` 和 `USE cinevault;`，可直接执行。

### 2.3 验证数据库

```bash
mysql -u root -p cinevault -e "SHOW TABLES;"
mysql -u root -p cinevault -e "SELECT COUNT(*) FROM mv_movies;"
```

---

## 3. 后端配置与启动

### 3.1 配置环境变量

```bash
# 复制环境变量模板
cd /path/to/cinevault
cp deploy/env.example deploy/.env

# 编辑 .env 文件，填入实际值
vim deploy/.env
```

关键配置项说明：

| 变量               | 说明                                       | 生产建议                         |
|-------------------|-------------------------------------------|---------------------------------|
| `DB_PASSWORD`      | MySQL 密码                                  | 使用强密码，不要用默认值            |
| `JWT_SECRET`       | JWT 签名密钥                                | `openssl rand -base64 64` 生成   |
| `DEEPSEEK_API_KEY` | DeepSeek AI API Key（可选）                  | 不填则禁用 AI 功能                |
| `LOG_PATH`         | 日志目录                                    | 建议使用 `/var/log/cinevault`    |

### 3.2 构建

```bash
# 方法一：使用 Maven Wrapper（推荐，无需安装 Maven）
cd /path/to/cinevault/server
./mvnw package -DskipTests

# 方法二：使用系统 Maven
mvn package -DskipTests
```

构建成功后，JAR 文件位于：
```
server/movie-server-service/target/movie-server-service-1.0.0-SNAPSHOT.jar
```

### 3.3 启动

**方法一：使用部署脚本（推荐）**

```bash
cd /path/to/cinevault
source deploy/.env
./deploy/start.sh deploy/.env
```

**方法二：手动启动**

```bash
cd /path/to/cinevault

# 加载环境变量
export $(grep -v '^#' deploy/.env | xargs)

# 启动后端
nohup java -jar \
    -Dspring.profiles.active=prod \
    -Dserver.port=8080 \
    server/movie-server-service/target/movie-server-service-1.0.0-SNAPSHOT.jar \
    > logs/backend.log 2>&1 &

echo $! > run/backend.pid
```

### 3.4 配置为 systemd 服务（推荐）

```bash
# 创建 systemd 服务文件
sudo tee /etc/systemd/system/cinevault-backend.service << 'EOF'
[Unit]
Description=CineVault Backend Service
After=network.target mysql.service redis.service rabbitmq-server.service
Wants=mysql.service redis.service rabbitmq-server.service

[Service]
Type=simple
User=cinevault
Group=cinevault
WorkingDirectory=/opt/cinevault
EnvironmentFile=/opt/cinevault/deploy/.env
ExecStart=/usr/bin/java -jar \
    -Dspring.profiles.active=prod \
    -Dserver.port=8080 \
    /opt/cinevault/server/movie-server-service/target/movie-server-service-1.0.0-SNAPSHOT.jar
ExecStop=/bin/kill -15 $MAINPID
StandardOutput=append:/var/log/cinevault/backend.log
StandardError=append:/var/log/cinevault/backend.log
Restart=on-failure
RestartSec=10

[Install]
WantedBy=multi-user.target
EOF

# 启用服务
sudo systemctl daemon-reload
sudo systemctl enable cinevault-backend
sudo systemctl start cinevault-backend

# 查看状态
sudo systemctl status cinevault-backend
```

### 3.5 验证后端

```bash
# 健康检查
curl http://localhost:8080/actuator/health

# 查看日志
tail -f logs/backend.log
```

---

## 4. 前端构建与部署

### 4.1 构建前端

```bash
cd /path/to/cinevault/client

# 安装依赖
pnpm install

# 构建生产版本
pnpm run build
```

构建产物位于 `client/dist/` 目录，包含：
- `index.html` - SPA 入口
- `assets/` - JS/CSS/图片等静态资源

### 4.2 配置 API 地址

前端构建时会使用 Vite 配置中的 proxy。生产环境通过 Nginx 反向代理，无需修改前端代码。

如果需要直接指定后端地址，可在 `vite.config.ts` 中修改或通过环境变量注入。

### 4.3 Vite Preview（测试用，不用于生产）

```bash
cd /path/to/cinevault/client
pnpm run preview
# 默认端口 4173
```

---

## 5. Nginx 配置

### 5.1 安装配置文件

```bash
# 修改 nginx.conf 中的 <PROJECT_ROOT> 为实际路径
# 例如：/opt/cinevault
sed -i 's|<PROJECT_ROOT>|/opt/cinevault|g' deploy/nginx.conf

# 复制到 Nginx 配置目录
sudo cp deploy/nginx.conf /etc/nginx/conf.d/cinevault.conf

# 测试配置
sudo nginx -t

# 重载 Nginx
sudo nginx -s reload
```

### 5.2 HTTPS 配置（强烈推荐生产环境）

```bash
# 使用 Certbot 获取免费 SSL 证书
sudo apt install certbot python3-certbot-nginx -y
sudo certbot --nginx -d your-domain.com

# 证书会自动续期（certbot timer）
sudo systemctl status certbot.timer
```

启用 HTTPS 后，修改 `nginx.conf`：

```nginx
server {
    listen 80;
    server_name your-domain.com;
    return 301 https://$server_name$request_uri;
}

server {
    listen 443 ssl http2;
    server_name your-domain.com;

    ssl_certificate     /etc/letsencrypt/live/your-domain.com/fullchain.pem;
    ssl_certificate_key /etc/letsencrypt/live/your-domain.com/privkey.pem;
    ssl_protocols       TLSv1.2 TLSv1.3;
    ssl_ciphers         HIGH:!aNULL:!MD5;

    # ... 其余配置与 deploy/nginx.conf 相同 ...
}
```

### 5.3 Nginx 配置要点

| 配置项                           | 值      | 说明                        |
|---------------------------------|---------|----------------------------|
| `client_max_body_size`          | 100m    | 允许 100MB 以内的文件上传     |
| `gzip`                          | on      | 启用 gzip 压缩节省带宽        |
| `/api/` 路径                    | 代理到 8080 | SpringBoot 后端           |
| `/ws/` 路径                     | 代理到 8080 | WebSocket 连接              |
| 其他路径                         | 静态文件   | Vue SPA 前端               |

---

## 6. 防火墙与端口配置

### 6.1 开放端口

生产环境建议只开放 80 和 443 端口对外，后端 8080、MySQL 3306 等仅本地访问。

```bash
# ---- firewalld (CentOS/RHEL) ----
sudo firewall-cmd --permanent --add-service=http
sudo firewall-cmd --permanent --add-service=https
sudo firewall-cmd --reload

# ---- ufw (Ubuntu) ----
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp
sudo ufw allow 22/tcp   # SSH
sudo ufw enable
sudo ufw status

# ---- iptables ----
sudo iptables -A INPUT -p tcp --dport 80 -j ACCEPT
sudo iptables -A INPUT -p tcp --dport 443 -j ACCEPT
sudo iptables-save > /etc/iptables/rules.v4
```

### 6.2 云平台安全组

如果部署在阿里云/腾讯云/AWS 等云平台，需要在安全组中放行以下端口：

| 端口   | 协议  | 来源       | 用途         |
|-------|------|-----------|-------------|
| 22    | TCP  | 管理 IP    | SSH 远程管理  |
| 80    | TCP  | 0.0.0.0/0 | HTTP 访问    |
| 443   | TCP  | 0.0.0.0/0 | HTTPS 访问   |

> **重要**：MySQL(3306)、Redis(6379)、RabbitMQ(5672/15672) 等端口**不要**对外开放。

### 6.3 bind-address 安全检查

```bash
# MySQL - 确保只监听本地
sudo vim /etc/mysql/mysql.conf.d/mysqld.cnf
# bind-address = 127.0.0.1

# Redis - 确保只监听本地
sudo vim /etc/redis/redis.conf
# bind 127.0.0.1
# protected-mode yes
```

---

## 7. 常见问题排查

### 7.1 后端启动失败

**症状**：`backend.log` 显示 `CommunicationsException: Communications link failure`

**排查**：
```bash
# 检查 MySQL 是否运行
sudo systemctl status mysql

# 检查数据库连接
mysql -h localhost -u root -p cinevault -e "SELECT 1"

# 检查 .env 中的数据库配置
cat deploy/.env | grep DB_
```

**症状**：`Failed to configure a DataSource: 'url' attribute is not specified`

**解决**：确保 `application-prod.yml` 中的环境变量名与 `.env` 中的一致。

### 7.2 Redis 连接失败

**症状**：`Unable to connect to Redis`

**排查**：
```bash
# 检查 Redis 是否运行
redis-cli ping

# 检查监听地址
sudo netstat -tlnp | grep 6379
```

### 7.3 前端页面空白

**症状**：访问前端显示空白页或 404

**排查**：
```bash
# 确认 dist/ 目录存在
ls -la client/dist/

# 检查 Nginx root 路径配置
nginx -T | grep "root "

# 检查 Nginx 错误日志
sudo tail -f /var/log/nginx/error.log
```

**原因**：通常是 Nginx `root` 路径配置错误或 `<PROJECT_ROOT>` 未替换。

### 7.4 API 请求 502 Bad Gateway

**症状**：前端能加载但 API 请求返回 502

**排查**：
```bash
# 确认后端是否运行
curl http://localhost:8080/actuator/health

# 检查后端 PID
cat run/backend.pid

# 查看后端日志
tail -100 logs/backend.log

# 检查 Nginx 错误日志
sudo tail -f /var/log/nginx/error.log
```

### 7.5 WebSocket 连接失败

**症状**：浏览器控制台显示 WebSocket 连接被拒绝

**排查**：
- 确认 Nginx 配置中 `/ws/` location 包含 `Upgrade` 和 `Connection` headers
- 确认后端 WebSocket 端点正常工作
- 检查是否有中间代理（如 CDN）不支持 WebSocket

### 7.6 文件上传超过大小限制

**症状**：上传文件时返回 413 Request Entity Too Large

**解决**：
- Nginx: `client_max_body_size` 设为 `100m`（已配置）
- SpringBoot: `spring.servlet.multipart.max-file-size` 设为 `100MB`（已配置）

### 7.7 内存不足

**症状**：后端频繁 OOM 或被系统 OOM Killer 杀死

**解决**：
```bash
# 调整 JVM 内存
java -Xms512m -Xmx2048m -jar ...

# 或修改 systemd 服务文件中的 ExecStart
```

### 7.8 日志文件过大

**解决**：配置 logrotate

```bash
sudo tee /etc/logrotate.d/cinevault << 'EOF'
/var/log/cinevault/*.log {
    daily
    rotate 30
    compress
    delaycompress
    missingok
    notifempty
    copytruncate
    maxsize 100M
}
EOF
```
