## Дашборд Node Exporter Quickstart (13978)

Дашборд импортировался вручную; JSON в репозиторий не добавлен.

### Исправления для работы:
- Добавлен `network_mode: host` в docker-compose.yml для node-exporter, а также настроен доступ Prometheus через `host.docker.internal:9100` в prometheus.yml
- Добавлен `extra_hosts` в prometheus для доступа к хосту
- Изменён `job_name` в `prometheus.yml` с `node_exporter` на `node`
- Перезапущен Prometheus

## Стресс-тест
- До запуска скрипта
![](screenshots/before-script.png)
- После запуска скрипта
![](screenshots/after-script.png)
- После запуска `stress -c 2 -i 1 -m 1 --vm-bytes 32M -t 10s`
![](screenshots/after-stress.png)

### Тестирование сети с iperf3
- `iperf3 -c $TARGET_IP -t 120`
- Во время замера iperf3: ![](screenshots/network-during-iperf.png)
