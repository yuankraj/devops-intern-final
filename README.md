# DevOps Intern — Final Assessment

![CI Pipeline](https://github.com/<YOUR_GITHUB_USERNAME>/devops-intern-final/actions/workflows/ci.yml/badge.svg)

| Field       | Value                  |
|-------------|------------------------|
| **Name**    | *Your Name Here*       |
| **Date**    | 2026-05-27             |
| **Project** | DevOps Intern Final    |

> A complete DevOps workflow demonstrating Linux scripting, Docker containerization, CI/CD with GitHub Actions, Nomad job deployment, and log monitoring with Grafana Loki.

---

## 📁 Repository Structure

```
devops-intern-final/
├── hello.py                        # Sample app — prints "Hello, DevOps!"
├── Dockerfile                      # Containerizes hello.py
├── .gitignore
├── .github/
│   └── workflows/
│       └── ci.yml                  # GitHub Actions CI pipeline
├── scripts/
│   └── sysinfo.sh                  # Linux system info script
├── nomad/
│   └── hello.nomad                 # Nomad job specification
├── monitoring/
│   ├── loki_setup.txt              # Loki setup documentation
│   └── promtail-config.yml         # Promtail config for log forwarding
└── README.md                       # This file
```

---

## 1 — Git & GitHub Setup

```bash
git clone https://github.com/<YOUR_GITHUB_USERNAME>/devops-intern-final.git
cd devops-intern-final
python3 hello.py     # → "Hello, DevOps!"
```

---

## 2 — Linux & Scripting Basics

A shell script (`scripts/sysinfo.sh`) that prints the current user, date, and disk usage:

```bash
chmod +x scripts/sysinfo.sh
./scripts/sysinfo.sh
```

**Sample output:**

```
========================================
       System Information Report
========================================

>> Current User:
kali

>> Current Date & Time:
Wed May 27 02:49:58 AM EDT 2026

>> Disk Usage:
Filesystem      Size  Used Avail Use% Mounted on
/dev/sda1        79G   53G   23G  71% /
...

========================================
       End of Report
========================================
```

---

## 3 — Docker Basics

### Build the image

```bash
docker build -t hello-devops .
```

### Run the container

```bash
docker run --rm hello-devops
```

**Expected output:**

```
Hello, DevOps!
```

### Dockerfile highlights

- Base image: `python:3.12-slim` (minimal footprint)
- Copies only `hello.py` into `/app`
- Runs `python hello.py` as the default command

---

## 4 — CI/CD with GitHub Actions

The workflow at `.github/workflows/ci.yml` triggers on every push and pull request to `main`. It:

1. Checks out the repo
2. Runs `python hello.py`
3. Runs `scripts/sysinfo.sh`
4. Builds the Docker image
5. Runs the Docker container

**Status badge** is displayed at the top of this README.  
After pushing to GitHub, replace `<YOUR_GITHUB_USERNAME>` in the badge URL with your actual username.

View pipeline runs: **Actions** tab → **CI Pipeline**

---

## 5 — Job Deployment with Nomad

The Nomad job file is at `nomad/hello.nomad`.

### Prerequisites

- [HashiCorp Nomad](https://developer.hashicorp.com/nomad/install) installed
- A Nomad agent running (`nomad agent -dev` for local testing)
- The `hello-devops` Docker image built locally

### Run the job

```bash
# Start Nomad in dev mode (single-node cluster)
nomad agent -dev &

# Submit the job
nomad job run nomad/hello.nomad

# Check status
nomad job status hello-devops

# View logs
nomad alloc logs <ALLOC_ID>

# Stop the job
nomad job stop hello-devops
```

### Job specification

| Setting    | Value           |
|------------|-----------------|
| Type       | `service`       |
| Driver     | `docker`        |
| Image      | `hello-devops`  |
| CPU        | 100 MHz         |
| Memory     | 64 MB           |
| Restarts   | 3 attempts / 5m |

---

## 6 — Monitoring with Grafana Loki

Full setup instructions are in [`monitoring/loki_setup.txt`](monitoring/loki_setup.txt).

### Quick start

```bash
# 1. Start Loki
docker run -d --name=loki -p 3100:3100 grafana/loki:2.9.4

# 2. Start Promtail (forwards Docker logs to Loki)
docker run -d --name=promtail \
  --link loki \
  -v /var/run/docker.sock:/var/run/docker.sock \
  -v $(pwd)/monitoring/promtail-config.yml:/etc/promtail/config.yml \
  grafana/promtail:2.9.4 \
  -config.file=/etc/promtail/config.yml

# 3. Run the hello-devops container to generate logs
docker run --name hello-test hello-devops:latest

# 4. Query logs from Loki
curl -G http://localhost:3100/loki/api/v1/query_range \
  --data-urlencode 'query={container="hello-test"}' \
  --data-urlencode 'limit=50'
```

### Optional: Grafana UI

```bash
docker run -d --name=grafana -p 3000:3000 grafana/grafana:latest
# Open http://localhost:3000 → Add Loki data source → Explore
```

---

## ✅ Checklist

| # | Step                        | Status |
|---|-----------------------------|--------|
| 1 | Git & GitHub Setup          | ✅      |
| 2 | Linux & Scripting Basics    | ✅      |
| 3 | Docker Basics               | ✅      |
| 4 | CI/CD with GitHub Actions   | ✅      |
| 5 | Nomad Job Deployment        | ✅      |
| 6 | Monitoring with Grafana Loki| ✅      |

---

## How to Run Everything Locally

```bash
# Clone the repo
git clone https://github.com/<YOUR_GITHUB_USERNAME>/devops-intern-final.git
cd devops-intern-final

# 1. Run the Python script
python3 hello.py

# 2. Run the system info script
./scripts/sysinfo.sh

# 3. Build & run the Docker container
docker build -t hello-devops .
docker run --rm hello-devops

# 4. CI/CD runs automatically on push (see Actions tab)

# 5. Deploy with Nomad (requires Nomad installed)
nomad agent -dev &
nomad job run nomad/hello.nomad

# 6. Start Loki monitoring stack
docker run -d --name=loki -p 3100:3100 grafana/loki:2.9.4
# (see monitoring/loki_setup.txt for full instructions)
```

---

## License

This project is for educational purposes as part of a DevOps internship assessment.
