#!/bin/bash
# ============================================================================
# CineVault - Stop Script (Linux/Mac)
# ============================================================================
# Usage: ./stop.sh
# ============================================================================

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
PID_DIR="${PROJECT_ROOT}/run"
BACKEND_PID_FILE="${PID_DIR}/backend.pid"

echo "========================================="
echo "  CineVault - Stopping Services"
echo "========================================="

# ---------------------------------------------------------------------------
# 1. Stop SpringBoot backend
# ---------------------------------------------------------------------------
echo ""
echo "[1/2] Stopping SpringBoot backend..."

if [ -f "$BACKEND_PID_FILE" ]; then
    BACKEND_PID=$(cat "$BACKEND_PID_FILE")
    if kill -0 "$BACKEND_PID" 2>/dev/null; then
        echo "  Sending SIGTERM to backend (PID: $BACKEND_PID)..."
        kill "$BACKEND_PID"

        # Wait for graceful shutdown (max 30s)
        ATTEMPTS=0
        while [ $ATTEMPTS -lt 15 ] && kill -0 "$BACKEND_PID" 2>/dev/null; do
            sleep 2
            ATTEMPTS=$((ATTEMPTS + 1))
        done

        # Force kill if still running
        if kill -0 "$BACKEND_PID" 2>/dev/null; then
            echo "  Backend did not stop gracefully; force killing..."
            kill -9 "$BACKEND_PID"
        fi
        echo "  [OK] Backend stopped"
    else
        echo "  Backend process not found (stale PID file)"
    fi
    rm -f "$BACKEND_PID_FILE"
else
    echo "  No backend PID file found"
fi

# ---------------------------------------------------------------------------
# 2. Stop Nginx
# ---------------------------------------------------------------------------
echo ""
echo "[2/2] Stopping Nginx..."

if command -v nginx &>/dev/null; then
    if pgrep -x nginx > /dev/null; then
        nginx -s quit 2>/dev/null || nginx -s stop
        echo "  [OK] Nginx stopped"
    else
        echo "  Nginx is not running"
    fi
else
    echo "  nginx not found; skipping"
fi

echo ""
echo "========================================="
echo "  CineVault - All services stopped!"
echo "========================================="
