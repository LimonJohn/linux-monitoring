# Linux monitoring: Bash, GoAccess, Prometheus and Grafana

[Русская версия](README.ru.md)

Two School 21 labs: Bash monitoring scripts and a real-time Linux monitoring stack.

## Overview

D03, five parts:

- Bash scripts for system information, colour output, configuration and filesystem research.

D04, eight parts:

- File generator, filesystem fill and cleanup.
- Log generator, GoAccess analysis.
- Prometheus, Grafana, ready dashboard and node-exporter from the official image.

## Results

- D03: scripts for hostname, timezone, OS, disk, memory and network information.
- D04: log generation, GoAccess reports, Prometheus metrics and Grafana dashboard.
- D03 scripts, D04 scripts and reports are included.

## Repository layout

```text
.
├── LICENSE
├── NOTICE
├── d03-monitoring
└── d04-monitoring
```

## How to read

Open the scripts and reports:

- [`d03-monitoring`](d03-monitoring)
- [`d04-monitoring`](d04-monitoring)

## Limitations

- Lab environment, not production.
- Scripts expect Ubuntu Server and the lab VM layout.
- Original assignment files and School 21 materials are not included; some task wording remains in the reports.

## License

MIT for the original scripts and report text. See [LICENSE](LICENSE) and [NOTICE](NOTICE).
