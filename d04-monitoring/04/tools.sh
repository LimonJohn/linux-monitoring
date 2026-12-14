#!/bin/bash

create_ip() {
  # Генерируем IP, избегая 0.x.x.x и широковещательных адресов
  echo "$((RANDOM % 254 + 1)).$((RANDOM % 256)).$((RANDOM % 256)).$((RANDOM % 254 + 1))"
}

create_status() {
  # КОДЫ ОТВЕТОВ:
    # 200 - OK: Запрос успешно обработан.
    # 201 - Created: Успешный запрос, в результате которого был создан ресурс.
    # 400 - Bad Request: Сервер не понимает запрос из-за неверного синтаксиса.
    # 401 - Unauthorized: Для получения ответа нужна аутентификация.
    # 403 - Forbidden: У клиента нет прав доступа к содержимому.
    # 404 - Not Found: Сервер не может найти запрашиваемый ресурс.
    # 500 - Internal Server Error: Внутренняя ошибка (сервер столкнулся с неожиданным условием).
    # 501 - Not Implemented: Метод запроса не поддерживается сервером.
    # 502 - Bad Gateway: Сервер, работая как шлюз, получил недействительный ответ.
    # 503 - Service Unavailable: Сервер не готов обрабатывать запрос (обычно из-за перегрузки).
  local codes=(200 201 400 401 403 404 500 501 502 503)
  echo "${codes[$((RANDOM%10))]}"
}

create_method() {
  local methods=("GET" "POST" "PUT" "PATCH" "DELETE")
  echo "${methods[$((RANDOM%5))]}"
}

create_url() {
  local paths=("/" "/favicon.ico" "/index.html" "/about" "/api/v1/users" "/images/logo.png" "/style.css" "/login" "/dashboard" "/containers/json")
  echo "${paths[$((RANDOM%10))]}"
}

create_agent() {
  local agents=(
    "Mozilla/5.0 (Windows NT 10.0; Win64; x64)"
    "Google Chrome/120.0.0.0 (Windows NT 10.0; Win64; x64)"
    "Opera/9.80 (Windows NT 6.0) Presto/2.12.388 Version/12.14"
    "Safari/537.36 (Macintosh; Intel Mac OS X 10_15_7)"
    "Internet Explorer/10.0 (compatible; MSIE 10.0; Windows NT 6.1)"
    "Microsoft Edge/120.0.0.0 (Windows NT 10.0; Win64; x64)"
    "Crawler and bot (compatible; Googlebot/2.1)"
    "Library and net tool (curl/7.68.0)"
    )
  echo "${agents[$((RANDOM%8))]}"
}

create_bytes() {
  # Случайное число отправленных байт $body_bytes_sent
  echo $((RANDOM % 1000 + 100))
}

create_referer() {
  local refs=("-" "http://example.com" "https://google.com/" "http://yandex.ru/")
  echo "${refs[$((RANDOM%4))]}"
}