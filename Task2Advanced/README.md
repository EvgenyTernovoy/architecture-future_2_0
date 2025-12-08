# Terraform CI/CD с удалённым состоянием в MinIO

## Описание проекта
Этот проект демонстрирует автоматизацию развёртывания инфраструктуры с использованием Terraform, удалённого хранения состояния в MinIO (S3-совместимое хранилище) и конвейера CI/CD на Jenkins.


## Предварительные требования

### 1. MinIO Сервер
- Установленный MinIO сервер для хранения состояния
- Доступ по HTTPS (рекомендуется для продакшена)
- Bucket для хранения состояния

### 2. Jenkins
- Установленный Jenkins с поддержкой Pipeline
- Плагины:
  - Pipeline
  - Credentials Binding
  - Git
  - HTML Publisher (опционально)

### 3. Terraform
- Terraform CLI (устанавливается автоматически в конвейере)
- Доступ к провайдерам (AWS, Azure, GCP и т.д.)

### 4. Учётные данные
В Jenkins необходимо добавить следующие credentials:

#### Secret Text / Username with Password:
1. `minio-access-key` - Access Key для MinIO
2. `minio-secret-key` - Secret Key для MinIO
3. `aws-access-key` - AWS Access Key ID
4. `aws-secret-key` - AWS Secret Access Key
5. `TF_TOKEN` - Token для Terraform Cloud/Enterprise (опционально)

## Настройка

### 1. Минимальная конфигурация MinIO
```bash
# Запуск MinIO в Docker
docker run -p 9000:9000 -p 9001:9001 \
  -e "MINIO_ROOT_USER=minioadmin" \
  -e "MINIO_ROOT_PASSWORD=minioadmin" \
  minio/minio server /data --console-address ":9001"

# Создание bucket
mc mb local/terraform-state
```

## Конвейер CI/CD

**Этапы Pipeline:**

- Подготовка: Установка Terraform, проверка версий

- Инициализация: terraform init с удалённым бэкендом

- План: terraform plan с созданием артефакта

- Подтверждение: Ручное подтверждение для apply/destroy

- Применение: terraform apply или terraform destroy