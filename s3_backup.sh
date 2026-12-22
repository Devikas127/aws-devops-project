#!/bin/bash
tar -czf "/tmp/$(hostname)_backup_$(date +%F_%H-%M).tar.gz" /var/www/html
aws s3 cp "/tmp/$(hostname)_backup_$(date +%F_%H-%M).tar.gz" s3://my-ec2-app-backups-2027/ && rm -f /tmp/$(hostname)_backup_*.tar.gz
