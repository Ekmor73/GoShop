#!/bin/bash

set -e

PROTO_DIR="./proto"
OUT_DIR="./proto"

echo "Генерируем Go код из .proto файлов..."

find "$PROTO_DIR" -name "*.proto" | while read -r proto_file; do
    echo "  Обрабатываем: $proto_file"
    protoc \
        --proto_path="$PROTO_DIR" \
        --go_out="$OUT_DIR" \
        --go_opt=paths=source_relative \
        --go-grpc_out="$OUT_DIR" \
        --go-grpc_opt=paths=source_relative \
        "$proto_file"
done

echo "Готово!"
