> Перевод подготовлен автоматически; при расхождениях используйте английский оригинал.

### Quick Start {#quick-start}

Для запросов нужен JWT-токен доступа. `[base]` — базовый URL FHIR-сервера, `%7C` кодирует разделитель между системой кодов и значением. См. [доступ к API UZ Core](https://dhp.uz/fhir/core/ru/api-access.html).

```http
GET [base]/Task/[id]
GET [base]/Task/[id]/_history
GET [base]/Task?code=https://terminology.dhp.uz/fhir/core/CodeSystem/task-codes-cs%7Cevidence-request
GET [base]/Task?code=https://terminology.dhp.uz/fhir/core/CodeSystem/task-codes-cs%7Cevidence-request&status=requested
```

Создание:

```http
POST [base]/Task
Content-Type: application/fhir+json
```

Отметка о выполнении или отмена: прочитайте запрос, измените `status`, укажите дату в `lastModified` и добавьте `note` или `statusReason` и отправьте обратно:

```http
PUT [base]/Task/[id]
Content-Type: application/fhir+json
If-Match: W/"[versionId]"
```

Полный список поддерживаемых параметров поиска приведён в [CapabilityStatement](https://dhp.uz/fhir/core/ru/CapabilityStatement-DHPCapabilityStatement.html).

### Связанные материалы

- [UZ Core Task Evidence Request](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-evidence-request-task.html)
