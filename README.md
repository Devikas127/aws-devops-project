# AWS & Linux DevOps Automation Project

Automated server administration, CI/CD health checks, cloud monitoring, and cost optimization across multiple AWS EC2 instances using **Shell Scripting, Git, Cron, Jenkins, CloudWatch, SNS, and AWS Lambda**.

---

## 🏗️ Architecture Overview

1. **Jenkins Controller (1 EC2 Instance):** Executes hourly health checks across 3 target EC2 servers via SSH (`sshagent`) using a `Jenkinsfile` stored in GitHub.
2. **Target App Servers (3 EC2 Instances):** Run automated S3 backups and log cleanups via Cron, stream system metrics/logs to CloudWatch, and automatically shut down every evening via Lambda.
3. **Monitoring & Alerts:** CloudWatch monitors CPU, Memory, Disk, and Syslogs, triggering SNS email alerts when thresholds are breached.
4. **Cost Optimization:** Amazon EventBridge triggers a Python (`boto3`) Lambda function every evening at 7:00 PM IST to stop running Dev instances.

---

## 📂 Repository Structure

| File | Description |
| :--- | :--- |
| `health_check.sh` | Checks server Hostname, Disk usage, Memory usage, and CPU load. |
| `s3_backup.sh` | Compresses `/var/www/html` and uploads backups to Amazon S3 (`my-ec2-app-backups-2027`). |
| `log_cleanup.sh` | Deletes `.log` files older than 7 days from `/var/log`. |
| `bulk_users.sh` | Reads usernames from `users.txt` and creates Linux user accounts in bulk. |
| `users.txt` | List of usernames for bulk creation. |
| `Jenkinsfile` | Declarative Jenkins Pipeline to run `health_check.sh` hourly across 3 EC2 servers. |

---

## ⚙️ Automation Schedules

* **Hourly Health Check (Jenkins):** `0 9-18 * * *` (Runs every hour during working hours across 3 EC2 servers)
* **Daily S3 Backup (Cron):** `0 13 * * *` (Runs daily at 6:30 PM IST before evening shutdown)
* **Weekly Log Cleanup (Cron):** `0 3 * * 0` (Runs every Sunday at 3:00 AM)
* **Evening Dev Instance Stop (EventBridge + Lambda):** `cron(30 13 * * ? *)` (Stops Dev EC2 instances daily at 7:00 PM IST)

---

## 🛡️ Security & Best Practices Used

* **IAM Roles over Access Keys:** EC2 instances use IAM Roles (`AmazonS3FullAccess`, `CloudWatchAgentServerPolicy`) and Lambda uses a least-privilege EC2 stop role—zero hardcoded AWS credentials.
* **Jenkins Credentials:** SSH private keys are securely managed via Jenkins Credentials and `sshagent`.
