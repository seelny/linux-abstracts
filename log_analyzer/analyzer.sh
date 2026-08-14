#!/bin/bash

if [ -z "$1" ]; then
    echo "Choose log file!"
    exit 1
fi

if [ ! -f "$1" ]; then
    echo "File '$1' not found!"
    exit 1
fi

TOTAL_REQUESTS=$(wc -l < "$1")
TOTAL_ERRORS=$(grep -E -c " (4[0-9]{2}|5[0-9]{2})" "$1")
TOP_IPS=$(grep -E " (4[0-9]{2}|5[0-9]{2})" "$1" | cut -d ' ' -f 1 | sort | uniq -c | sort -nr | head -n 3)

REPORT_DATE=$(date +"%Y-%m-%d_%H-%M-%S")
REPORT_FILE="reports/report_${REPORT_DATE}.txt"

cat << EOF > "$REPORT_FILE"
Log report: $1
Date: $(date)
Total requests: $TOTAL_REQUESTS
Total errors (4xx/5xx): $TOTAL_ERRORS
IPs with most errors: $TOP_IPS
EOF

echo "Анализ завершен! Отчет сохранен в: $REPORT_FILE"
