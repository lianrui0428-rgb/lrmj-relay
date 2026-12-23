#!/usr/bin/env bash
# 数据库备份脚本骨架（示例）
# 所有路径、容器名均为占位符；备份产物不进 git、不落在仓库目录内。
set -euo pipefail

CONTAINER="${CONTAINER_NAME:-relay-gateway}"
DB_PATH_IN_CONTAINER="${DB_PATH_IN_CONTAINER:-/data/one-api.db}"
BACKUP_DIR="${BACKUP_DIR:-/var/backups/relay}"
KEEP_DAYS="${KEEP_DAYS:-7}"

mkdir -p "$BACKUP_DIR"
STAMP=$(date +%Y%m%d-%H%M%S)
OUT="$BACKUP_DIR/db-$STAMP.tar.gz"

docker cp "$CONTAINER:$DB_PATH_IN_CONTAINER" "$BACKUP_DIR/db-$STAMP.tmp"
tar -czf "$OUT" -C "$BACKUP_DIR" "db-$STAMP.tmp"
rm -f "$BACKUP_DIR/db-$STAMP.tmp"

find "$BACKUP_DIR" -name 'db-*.tar.gz' -mtime "+$KEEP_DAYS" -delete

printf 'backup done: %s\n' "$OUT"
printf 'verify: tar -tzf %s\n' "$OUT"
