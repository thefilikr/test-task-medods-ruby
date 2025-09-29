# Patient Management API

REST API для управления пациентами, врачами и расчетом BMR/BMI на Rails 7 с PostgreSQL и Docker.

---

## 📦 Стек технологий

- Ruby on Rails 7 (API-only)
- PostgreSQL
- Docker & Docker Compose
- Blueprinter (JSON-сериализация)
- Pagy (пагинация)
- Rswag (документация Swagger)
- Httparty (внешние HTTP запросы)
- Dotenv (переменные окружения)

---

## 🛠 Установка и запуск

### 1. Клонируйте репозиторий

```bash
git clone https://github.com/yourusername/patient_management_api.git
cd patient_management_api
````

### 2. Создайте `.env` файл

Создайте файл `.env`:

```
DB_USER=patient_api
DB_PASSWORD=password
DB_NAME=patient_management
DB_HOST=db
RAILS_ENV=development
```

### 3. Запуск через Docker

```bash
docker-compose up --build
```

Команда автоматически:

* создаст базу данных
* применит миграции
* запустит Rails сервер на `0.0.0.0:3000`

---

## 🏗 Архитектура проекта

* **app/controllers/api/v1** — REST контроллеры
* **app/models** — модели с ассоциациями и валидациями
* **app/services** — бизнес-логика (BMR/BMI расчеты, внешние API)
* **app/queries** — Query Objects для фильтрации
* **app/serializers** — Blueprinter сериализаторы
* **app/controllers/concerns** — вспомогательные модули (пагинация, обработка ошибок)

---

## 🔹 Модели

* `Patient` — пациент с уникальными данными и параметрами роста/веса
* `Doctor` — врач
* `PatientDoctor` — связь many-to-many между пациентами и врачами
* `BmrCalculation` — история расчетов BMR
* (BmiClient и сервисы для BMI)

---

## 🔗 API Endpoints

### Patients

| Метод  | URL                    | Описание                                    |
| ------ | ---------------------- | ------------------------------------------- |
| GET    | `/api/v1/patients`     | Список пациентов с фильтрацией и пагинацией |
| POST   | `/api/v1/patients`     | Создание нового пациента                    |
| GET    | `/api/v1/patients/:id` | Получение пациента                          |
| PATCH  | `/api/v1/patients/:id` | Обновление пациента                         |
| DELETE | `/api/v1/patients/:id` | Удаление пациента                           |

### Doctors

| Метод  | URL                   | Описание         |
| ------ | --------------------- | ---------------- |
| GET    | `/api/v1/doctors`     | Список врачей    |
| POST   | `/api/v1/doctors`     | Создание врача   |
| GET    | `/api/v1/doctors/:id` | Получение врача  |
| PATCH  | `/api/v1/doctors/:id` | Обновление врача |
| DELETE | `/api/v1/doctors/:id` | Удаление врача   |

### BMR Calculations

| Метод | URL                                             | Описание         |
| ----- | ----------------------------------------------- | ---------------- |
| POST  | `/api/v1/patients/:patient_id/bmr_calculations` | Расчет BMR       |
| GET   | `/api/v1/patients/:patient_id/bmr_calculations` | История расчетов |

### BMI Calculations

| Метод | URL                                            | Описание   |
| ----- | ---------------------------------------------- | ---------- |
| POST  | `/api/v1/patients/:patient_id/bmi_calculation` | Расчет BMI |

---

## 📊 Пагинация и фильтры

* Используется Pagy для пагинации всех коллекций.
* Query Objects для фильтрации по параметрам (имя, фамилия, пол, дата рождения).

Пример запроса с фильтром:

```
GET /api/v1/patients?first_name=John&gender=male&page=2&items=10
```

---


## 📖 Документация Swagger

* Доступна по адресу: `http://localhost:3000/api-docs`
* Настроена через Rswag
* Включает все эндпоинты API с примерами запросов и ответов

Есть проблема. У меня браузер внезапно стал блокировать все запросы при тестировании API, без конкретных ошибок. Я лично все тесирую через Postman)

---

## 📝 Миграции и создание БД

Если нужно вручную:

```bash
docker-compose run web bundle exec rails db:create db:migrate
```

---

## ⚙️ Переменные окружения

* `DB_HOST` — хост PostgreSQL
* `DB_USERNAME` — пользователь БД
* `DB_PASSWORD` — пароль БД
* `DB_NAME` — имя БД
* `RAILS_ENV` — среда выполнения Rails (development/test/production)

---

## 👨‍💻 Разработка

* Все изменения делаются в `app/` по слоям: контроллеры → сервисы → модели
* Сериализация через Blueprinter (`app/serializers`)
* Ошибки централизованы в `app/controllers/concerns/error_handler.rb`
* Пагинация через `app/controllers/concerns/pagination.rb`

---

## 🔧 Docker команды

```bash
# Собрать и запустить проект
docker-compose up --build

# Запустить консоль Rails
docker-compose run web bundle exec rails c
```

---

## 📌 License

MIT License


