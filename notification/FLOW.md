# Flow Notification


## POST /notifications/notify

1. Validate request

- required: service, level, channel, template (mean is template_name), correlation_id

2. Dedup correlation_id

- if had (service, correlation_id) return 409 (conflict) to avoid send multiple

3. Get latest template

- query latest template by name with status ACTIVE

4. Render content

- use variable render title/content

5. In transaction

- insert `notifcations` with status='QUEUED'
- insert `outbox` with status='NEW', has payload to publish Kafka

6. Return response now 

- `202 Accepted`

7. Worker handle:

- outbox publisher read `NEW` -> publish Kafka
- consumer send by channel (email/msteams)
- update `notifications`: `QUEUED -> PUBLISHED -> PROCESSING -> SENT | FAILED`
