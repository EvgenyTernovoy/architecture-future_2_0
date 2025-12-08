# Каталог доменных событий

## События от Домена: Пациентский сервис

### PatientRegistered (Пациент зарегистрирован)
**Контекст-источник:** Patient Service  
**Семантика:** Новый пациент успешно зарегистрирован в системе  
**Минимальный контракт:**
```json
{
  "eventId": "uuid",
  "eventType": "PatientRegistered",
  "timestamp": "2024-01-15T10:30:00Z",
  "version": "1.0",
  "payload": {
    "patientId": "uuid",
    "firstName": "string",
    "lastName": "string",
    "email": "string",
    "phone": "string",
    "registrationDate": "date"
  }
}
```

### AppointmentScheduled (Приём запланирован)
**Контекст-источник:** Patient Service  
**Семантика:** Пациент записался на приём к врачу  
**Минимальный контракт:**
```json
{
  "eventId": "uuid",
  "eventType": "AppointmentScheduled",
  "timestamp": "2024-01-15T10:30:00Z",
  "version": "1.0",
  "payload": {
    "appointmentId": "uuid",
    "patientId": "uuid",
    "doctorId": "uuid",
    "scheduledDateTime": "datetime",
    "appointmentType": "string"
  }
}
```

## События от Домена: Финансовый сервис

### InvoiceCreated (Создан счёт)
**Контекст-источник:** Finance Service  
**Семантика:** Сформирован счёт на оплату услуг  
**Минимальный контракт:**
```json
{
  "eventId": "uuid",
  "eventType": "InvoiceCreated",
  "timestamp": "2024-01-15T10:30:00Z",
  "version": "1.0",
  "payload": {
    "invoiceId": "uuid",
    "patientId": "uuid",
    "amount": "decimal",
    "currency": "string",
    "dueDate": "date",
    "services": ["array of service ids"]
  }
}
```

### PaymentReceived (Платёж получен)
**Контекст-источник:** Finance Service  
**Семантика:** Поступила оплата по счёту  
**Минимальный контракт:**
```json
{
  "eventId": "uuid",
  "eventType": "PaymentReceived",
  "timestamp": "2024-01-15T10:30:00Z",
  "version": "1.0",
  "payload": {
    "paymentId": "uuid",
    "invoiceId": "uuid",
    "amount": "decimal",
    "paymentMethod": "string",
    "transactionDate": "datetime"
  }
}
```

### LoanApproved (Кредит одобрен)
**Контекст-источник:** Finance Service  
**Семантика:** Кредитная заявка одобрена  
**Минимальный контракт:**
```json
{
  "eventId": "uuid",
  "eventType": "LoanApproved",
  "timestamp": "2024-01-15T10:30:00Z",
  "version": "1.0",
  "payload": {
    "loanId": "uuid",
    "patientId": "uuid",
    "amount": "decimal",
    "interestRate": "decimal",
    "termMonths": "integer",
    "approvalDate": "date"
  }
}
```

## События от Домена: Клинические операции

### MedicalProcedureCompleted (Процедура завершена)
**Контекст-источник:** Clinical Operations  
**Семантика:** Медицинская процедура успешно выполнена  
**Минимальный контракт:**
```json
{
  "eventId": "uuid",
  "eventType": "MedicalProcedureCompleted",
  "timestamp": "2024-01-15T10:30:00Z",
  "version": "1.0",
  "payload": {
    "procedureId": "uuid",
    "patientId": "uuid",
    "doctorId": "uuid",
    "procedureType": "string",
    "completionDate": "datetime",
    "notes": "string"
  }
}
```

### InventoryLowStock (Низкий запас инвентаря)
**Контекст-источник:** Clinical Operations  
**Семантика:** Запас определённого материала достиг минимального уровня  
**Минимальный контракт:**
```json
{
  "eventId": "uuid",
  "eventType": "InventoryLowStock",
  "timestamp": "2024-01-15T10:30:00Z",
  "version": "1.0",
  "payload": {
    "itemId": "uuid",
    "itemName": "string",
    "currentQuantity": "integer",
    "minimumQuantity": "integer",
    "location": "string"
  }
}
```

## События от Домена: ИИ-аналитика

### AIDiagnosisGenerated (Сгенерирован диагноз ИИ)
**Контекст-источник:** AI Analytics  
**Семантика:** ИИ-система сгенерировала диагностическое заключение  
**Минимальный контракт:**
```json
{
  "eventId": "uuid",
  "eventType": "AIDiagnosisGenerated",
  "timestamp": "2024-01-15T10:30:00Z",
  "version": "1.0",
  "payload": {
    "analysisId": "uuid",
    "patientId": "uuid",
    "procedureId": "uuid",
    "confidenceScore": "decimal",
    "findings": "string",
    "modelVersion": "string"
  }
}
```

## События от Домена: Портал самообслуживания

### ReportGenerated (Отчёт сгенерирован)
**Контекст-источник:** Self-Service Portal  
**Семантика:** Пользователь сгенерировал новый отчёт  
**Минимальный контракт:**
```json
{
  "eventId": "uuid",
  "eventType": "ReportGenerated",
  "timestamp": "2024-01-15T10:30:00Z",
  "version": "1.0",
  "payload": {
    "reportId": "uuid",
    "userId": "uuid",
    "reportType": "string",
    "parameters": "object",
    "generationTime": "integer"
  }
}
```

## Матрица подписок на события

| Событие | Источник | Подписчики |
|---------|----------|------------|
| PatientRegistered | Patient Service | Finance Service, Portal, AI Analytics |
| AppointmentScheduled | Patient Service | Clinical Operations, Portal |
| InvoiceCreated | Finance Service | Patient Service, Portal |
| PaymentReceived | Finance Service | Patient Service, Clinical Operations, Portal |
| LoanApproved | Finance Service | Patient Service, Portal, Compliance |
| MedicalProcedureCompleted | Clinical Operations | Finance Service, AI Analytics, Portal |
| InventoryLowStock | Clinical Operations | Procurement, Portal |
| AIDiagnosisGenerated | AI Analytics | Clinical Operations, Portal, Research |
| ReportGenerated | Portal | Catalog, Usage Analytics |
```
