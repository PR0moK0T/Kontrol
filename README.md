# kontrol

[![CI/CD](https://github.com/pr0mok0t/kontrol/actions/workflows/push.yml/badge.svg)](https://github.com/pr0mok0t/kontrol/actions/workflows/push.yml)

Блог на [JS Fastify Blog](https://github.com/hexlet-components/js-fastify-blog), упакованный в Docker Compose (приложение + PostgreSQL + Caddy).

## Требования

- Docker с Compose версии 2 (`docker compose version`)
- make

## Запуск для разработки

```bash
make setup
make dev
```

Сертификат самоподписной, браузер покажет предупреждение.

## Тесты

```bash
make ci
```

Тесты идут в отдельном проекте Compose (`blog-test`) со своим томом БД. После прогона ресурсы удаляются, а `make ci` возвращает код завершения тестов.

## Docker-образ

Образ: [`pr0mok0t/kontrol`](https://hub.docker.com/r/pr0mok0t/kontrol). Публикуется из CI после успешных тестов с тегами `latest` и `<полный sha коммита>`.

Узнать, из какого коммита собран образ, и сверить digest:

```bash
docker buildx imagetools inspect pr0mok0t/kontrol:<COMMIT_SHA>
```

Строка `Digest` должна совпадать с digest в сводке запуска workflow.

## Данные

База лежит в именованном томе `db-data`: `docker compose down` данные сохраняет, `docker compose down -v` удаляет.
