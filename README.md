# 🛡️ SSH & Network Brute-Force Detector

A lightweight, native Bash log-analysis tool designed to detect potential SSH and network Brute-Force attacks by parsing traffic logs and flagging IP addresses exceeding configured failure thresholds.

## 🎯 Overview

Brute-force attacks are among the most common threats faced by exposed Linux servers. This tool automates threat detection by filtering log files, aggregating failed authentication attempts, and triggering security alerts when an anomaly is detected.

## 🚀 Features

- **Zero External Dependencies:** Built using core Linux utilities (`grep`, `awk`, `sort`, `uniq`, `bash`).
- **Dynamic Parsing:** Handles raw log output and isolates source IPs.
- **Configurable Thresholds:** Easily adjust detection sensitivity for different environments.
- **Clean Alerting:** Suppresses noise (successful logins, isolated human errors) to highlight actual threats.

## 🛠️ Architecture & Pipeline Flow

```text
[ Raw Log File ] ──> [ grep "FAILED" ] ──> [ awk (Extract IP) ]
                                                    │
[ Alert Output ] <── [ Threshold Check ] <── [ sort | uniq -c ]
```

## 📦 Usage

1. **Clone the repository:**
   ```bash
   git clone [https://github.com/YOUR_USERNAME/ssh-bruteforce-detector.git](https://github.com/YOUR_USERNAME/ssh-bruteforce-detector.git)
   cd ssh-bruteforce-detector
   ```

2. **Make the script executable:**
   ```bash
   chmod +x scripts/detector.sh
   ```

3. **Run the detector:**
   ```bash
   ./scripts/detector.sh
   ```

## 🧪 Sample Output

```text
==============================
===== BRUTEFORCE DETECTOR ====
==============================
                --THE NETWORK LOG IS--

DATE                IP            SUBNET   P  ATTEMPT
2026-08-09T10:00:01 192.168.1.105 10.0.0.1 80 SUCCESS
...

CHECKING ATTEMPTS
----------------
🚨 [ALERT] Possible Brute Force from IP: 185.220.101.5 (6 attempts failed)
```

## 📝 License

Distributed under the MIT License. See `LICENSE` for more information.# SSH_Bruteforce_Detector
