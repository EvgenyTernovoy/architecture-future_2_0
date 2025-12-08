#!/bin/bash

# Скрипт для настройки MinIO сервера и bucket для хранения состояния

set -e

MINIO_ACCESS_KEY=${1:-"minioadmin"}
MINIO_SECRET_KEY=${2:-"minioadmin"}
MINIO_BUCKET=${3:-"terraform-state"}
MINIO_ENDPOINT=${4:-"http://localhost:9000"}

# Установка MinIO (пример для Ubuntu/Debian)
install_minio() {
    echo "Установка MinIO..."
    wget https://dl.min.io/server/minio/release/linux-amd64/minio
    chmod +x minio
    sudo mv minio /usr/local/bin/
    
    # Создание директории для данных
    sudo mkdir -p /var/lib/minio
    sudo chown -R $USER:$USER /var/lib/minio
}

# Запуск MinIO в фоне
start_minio() {
    echo "Запуск MinIO..."
    export MINIO_ROOT_USER=$MINIO_ACCESS_KEY
    export MINIO_ROOT_PASSWORD=$MINIO_SECRET_KEY
    nohup minio server /var/lib/minio --console-address ":9001" > minio.log 2>&1 &
    
    # Ожидание запуска
    sleep 5
}

# Создание bucket для Terraform состояния
create_bucket() {
    echo "Создание bucket: $MINIO_BUCKET"
    
    # Установка mc (MinIO Client)
    wget https://dl.min.io/client/mc/release/linux-amd64/mc
    chmod +x mc
    sudo mv mc /usr/local/bin/
    
    # Настройка alias
    mc alias set local $MINIO_ENDPOINT $MINIO_ACCESS_KEY $MINIO_SECRET_KEY
    
    # Создание bucket
    mc mb local/$MINIO_BUCKET --ignore-existing
    
    # Настройка политики bucket
    mc anonymous set download local/$MINIO_BUCKET
}

# Настройка политик доступа
setup_policies() {
    echo "Настройка политик доступа..."
    
    # Создание политики для CI/CD
    cat > terraform-policy.json << EOF
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Action": [
        "s3:ListBucket",
        "s3:GetBucketLocation"
      ],
      "Resource": "arn:aws:s3:::$MINIO_BUCKET"
    },
    {
      "Effect": "Allow",
      "Action": [
        "s3:GetObject",
        "s3:PutObject",
        "s3:DeleteObject"
      ],
      "Resource": "arn:aws:s3:::$MINIO_BUCKET/*"
    }
  ]
}
EOF
}

main() {
    install_minio
    start_minio
    create_bucket
    setup_policies
    
    echo "MinIO настроен!"
    echo "Endpoint: $MINIO_ENDPOINT"
    echo "Bucket: $MINIO_BUCKET"
    echo "Access Key: $MINIO_ACCESS_KEY"
    echo "Secret Key: $MINIO_SECRET_KEY"
    echo "Console: ${MINIO_ENDPOINT%:*}:9001"
}

main "$@"