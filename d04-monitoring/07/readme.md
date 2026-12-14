## Установить Docker
#### Пакет из официального репозитория (наш вариант)
- `sudo apt update`
- `sudo apt install -y docker.io docker-compose-v2`
- `sudo usermod -aG docker $USER`
- `sudo systemctl enable docker`
- `sudo systemctl start docker`
- `newgrp docker`
#### Пакет от Docker Inc
- `sudo install -m 0755 -d /etc/apt/keyrings`
- `sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc`
- `sudo chmod a+r /etc/apt/keyrings/docker.asc`
- `echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable" | sudo tee /etc/apt/sources.list.d/docker.list`
- `sudo apt update`
- `sudo apt install -y docker-ce docker-ce-cli containerd.io docker-compose-plugin docker-buildx-plugin`
- `sudo usermod -aG docker $USER`
- `sudo systemctl restart docker`
- И всё-же полезли баги, я буду использовать устаревший пакет из репозитория Ubuntu
#### Проверка
- `docker --version`
- `docker compose version`
- `docker run hello-world`

## Поднять контейнеры и прокинуть доступ в хостовую ОС
- `scp -r . user@ws22:~/07`
- `docker compose up -d`
- `docker compose ps`
- `ssh -L 9090:localhost:9090 -L 3000:localhost:3000 -L 9100:localhost:9100 user@ws22`  

#### Доступ к веб-мордам
- Prometheus: http://localhost:9090
- Grafana: http://localhost:3000 (demo credentials are in docker-compose.yml)
- Node Exporter: http://localhost:9100

## Добавить метрики в Grafana
- ~~CPU `100 - (avg by (instance) (rate(node_cpu_seconds_total{mode="idle"}[1m])) * 100)`~~
- ~~RAM `node_memory_MemAvailable_bytes / 1024^2`~~
- ~~Disk I/O `rate(node_disk_io_time_seconds_total[1m]) * 100`~~
- ~~Disk Avail Space `node_filesystem_avail_bytes{mountpoint="/"} / 1024 / 1024 / 1024`~~
- **UPD:** Дашборд с метриками теперь загружается автоматически при старте контейнеров

## Стресс-тест
- До запуска скрипта
![](screenshots/before-script.png)
- После запуска скрипта
![](screenshots/after-script.png)
- После запуска `stress -c 2 -i 1 -m 1 --vm-bytes 32M -t 10s`
![](screenshots/after-stress.png)
- Стресс-тест на 15-минутном графике
![](screenshots/after-stress-15min.png)

