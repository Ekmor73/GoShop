# 🛍️ GoShop — Microservices Learning Project

Учебный проект интернет-магазина на Go с микросервисной архитектурой.

## Сервисы

| Сервис | Порт | Описание |
|--------|------|----------|
| user-service | 8081 | Регистрация, авторизация, JWT |
| product-service | 8082 / 9082 | Каталог товаров |
| order-service | 8083 | Заказы, Saga оркестратор |
| payment-service | 9084 | Платежи (gRPC) |
| notification-service | 8085 | Уведомления (Kafka) |

## Стек

- **Go** — основной язык
- **gRPC** — межсервисное общение
- **Kafka** — события между сервисами
- **PostgreSQL** — User, Order, Payment, Notification сервисы
- **MongoDB** — Product сервис
- **Redis** — кэш, JWT blacklist
- **OpenTelemetry + Jaeger** — трейсинг
- **Prometheus + Grafana** — метрики
- **ELK** — логи
- **Kubernetes + Helm** — оркестрация
- **GitHub Actions + ArgoCD** — CI/CD

## Быстрый старт
```bash
make up      # поднять инфраструктуру
make down    # остановить
make test    # запустить тесты
make lint    # линтер
```

## Фазы разработки

- [x] Фаза 1 — Инфраструктура
- [ ] Фаза 2 — User Service
- [ ] Фаза 3 — Product Service
- [ ] Фаза 4 — Order Service (Saga)
- [ ] Фаза 5 — Payment Service
- [ ] Фаза 6 — Notification Service
- [ ] Фаза 7 — Тесты
- [ ] Фаза 8 — Observability
- [ ] Фаза 9 — Kubernetes
- [ ] Фаза 10 — CI/CD
