#!/bin/bash
# ============================================================================
# CineVault - Start Script (Linux/Mac)
# ============================================================================
# Usage: ./start.sh [env_file]
#   env_file: Optional path to .env file (defaults to ./deploy/.env)
# ============================================================================

set -euo pipefail

# ---- Configuration ----
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
LOG_DIR="${PROJECT_ROOT}/logs"
PID_DIR="${PROJECT_ROOT}/run"
BACKEND_PID_FILE="${PID_DIR}/backend.pid"

# Load environment file
ENV_FILE="${1:-${SCRIPT_DIR}/.env}"
if [ -f "$ENV_FILE" ]; then
    echo "[INFO] Loading environment from ${ENV_FILE}"
    set -a
    source "$ENV_FILE"
    set +a
else
    echo "[WARN] No .env file found at ${ENV_FILE}; using defaults"
fi

# Default values
DB_HOST="${DB_HOST:-localhost}"
DB_PORT="${DB_PORT:-3306}"
DB_USER="${DB_USER:-root}"
DB_PASSWORD="${DB_PASSWORD:-}"
REDIS_HOST="${REDIS_HOST:-localhost}"
REDIS_PORT="${REDIS_PORT:-6379}"
RABBIT_HOST="${RABBIT_HOST:-localhost}"
RABBIT_PORT="${RABBIT_PORT:-5672}"
SERVER_PORT="${SERVER_PORT:-8080}"

# Create required directories
mkdir -p "$LOG_DIR" "$PID_DIR"

echo "========================================="
echo "  CineVault - Starting Services"
echo "========================================="

# ---------------------------------------------------------------------------
# 1. Check prerequisites
# ---------------------------------------------------------------------------
echo ""
echo "[1/4] Checking prerequisites..."

# MySQL
if command -v mysql &>/dev/null; then
    if mysql -h "$DB_HOST" -P "$DB_PORT" -u "$DB_USER" -p"$DB_PASSWORD" -e "SELECT 1" &>/dev/null; then
        echo "  [OK] MySQL is running"
    else
        echo "  [FAIL] MySQL is not reachable at ${DB_HOST}:${DB_PORT}"
        echo "         Please start MySQL and try again."
        exit 1
    fi
else
    echo "  [WARN] mysql client not found; skipping MySQL check"
fi

# Redis
if command -v redis-cli &>/dev/null; then
    if redis-cli -h "$REDIS_HOST" -p "$REDIS_PORT" ping &>/dev/null; then
        echo "  [OK] Redis is running"
    else
        echo "  [FAIL] Redis is not reachable at ${REDIS_HOST}:${REDIS_PORT}"
        echo "         Please start Redis and try again."
        exit 1
    fi
else
    echo "  [WARN] redis-cli not found; skipping Redis check"
fi

# RabbitMQ
if command -v rabbitmqctl &>/dev/null; then
    if rabbitmqctl status &>/dev/null; then
        echo "  [OK] RabbitMQ is running"
    else
        echo "  [FAIL] RabbitMQ is not running"
        echo "         Please start RabbitMQ and try again."
        exit 1
    fi
else
    echo "  [WARN] rabbitmqctl not found; skipping RabbitMQ check"
fi

# ---------------------------------------------------------------------------
# 2. Start SpringBoot backend
# ---------------------------------------------------------------------------
echo ""
echo "[2/4] Starting SpringBoot backend..."

# Kill existing backend if running
if [ -f "$BACKEND_PID_FILE" ]; then
    OLD_PID=$(cat "$BACKEND_PID_FILE")
    if kill -0 "$OLD_PID" 2>/dev/null; then
        echo "  Killing existing backend process (PID: $OLD_PID)..."
        kill "$OLD_PID"
        sleep 2
    fi
    rm -f "$BACKEND_PID_FILE"
fi

# Find the JAR file
JAR_FILE=$(ls -t "${PROJECT_ROOT}/server/movie-server-service/target/"movie-server-service-*.jar 2>/dev/null | head -1)

if [ -z "$JAR_FILE" ] || [ ! -f "$JAR_FILE" ]; then
    echo "  [FAIL] Backend JAR not found. Build it first:"
    echo "         cd ${PROJECT_ROOT}/server && mvn package -DskipTests"
    exit 1
fi

echo "  JAR: ${JAR_FILE}"
echo "  Log: ${LOG_DIR}/backend.log"

nohup java -jar \
    -Dspring.profiles.active=prod \
    -Dserver.port="$SERVER_PORT" \
    "$JAR_FILE" \
    >> "${LOG_DIR}/backend.log" 2>&1 &

BACKEND_PID=$!
echo "$BACKEND_PID" > "$BACKEND_PID_FILE"
echo "  [OK] Backend started (PID: $BACKEND_PID)"

# Wait for backend to be ready
echo "  Waiting for backend to be ready..."
MAX_WAIT=60
WAITED=0
while [ $WAITED -lt $MAX_WAIT ]; do
    if curl -s "http://localhost:${SERVER_PORT}/actuator/health" &>/dev/null; then
        echo "  [OK] Backend is ready (waited ${WAITED}s)"
        break
    fi
    sleep 2
    WAITED=$((WAITED + 2))
done

if [ $WAITED -ge $MAX_WAIT ]; then
    echo "  [WARN] Backend did not respond within ${MAX_WAIT}s; check ${LOG_DIR}/backend.log"
fi

# ---------------------------------------------------------------------------
# 3. Copy frontend dist/ to nginx serve path
# ---------------------------------------------------------------------------
echo ""
echo "[3/4] Preparing frontend static files..."

CLIENT_DIST="${PROJECT_ROOT}/client/dist"
NGINX_SERVE_PATH="${NGINX_SERVE_PATH:-${PROJECT_ROOT}/client/dist}"

if [ -d "$CLIENT_DIST" ]; then
    if [ "$NGINX_SERVE_PATH" != "$CLIENT_DIST" ]; then
        echo "  Copying ${CLIENT_DIST} -> ${NGINX_SERVE_PATH}"
        mkdir -p "$NGINX_SERVE_PATH"
        cp -r "${CLIENT_DIST}/"* "$NGINX_SERVE_PATH/"
    fi
    echo "  [OK] Frontend files at: ${NGINX_SERVE_PATH}"
else
    echo "  [WARN] Client dist/ not found at ${CLIENT_DIST}"
    echo "         Build frontend: cd ${PROJECT_ROOT}/client && pnpm install && pnpm run build"
fi

# ---------------------------------------------------------------------------
# 4. Start/reload Nginx
# ---------------------------------------------------------------------------
echo ""
echo "[4/4] Starting/reloading Nginx..."

if command -v nginx &>/dev/null; then
    if nginx -t 2>/dev/null; then
        if pgrep -x nginx > /dev/null; then
            echo "  Reloading Nginx..."
            nginx -s reload
        else
            echo "  Starting Nginx..."
            nginx
        fi
        echo "  [OK] Nginx is running"
    else
        echo "  [FAIL] Nginx configuration test failed"
        echo "         Check: nginx -t"
        exit 1
    fi
else
    echo "  [WARN] nginx not found; skipping Nginx"
    echo "         Install: apt install nginx  or  brew install nginx"
fi

# ---------------------------------------------------------------------------
# Done
# ---------------------------------------------------------------------------
echo ""
echo "========================================="
echo "  CineVault - All services started!"
echo "========================================="
echo "  Frontend:  http://localhost:80"
echo "  Backend:   http://localhost:${SERVER_PORT}"
echo "  Backend log: ${LOG_DIR}/backend.log"
echo "  Backend PID: $(cat ${BACKEND_PID_FILE} 2>/dev/null || echo 'N/A')"
echo ""
echo "  To stop:  ./deploy/stop.sh"
echo ""
