#!/usr/bin/env bash
set -euo pipefail
URL="${1:-https://aws.amazon.com}"
LOG_FILE="health_report.log"

generate_report(){
	echo "================================="
	echo "user: $(whoami)"
	echo "Server Health Report"
	echo "Host: $(hostname)"
	echo "Date: $(date)"
	echo "================================="

	echo -e "\n --- uptime ---"
	uptime

	echo -e "\n --- Memory usage ---"
	free -h

	echo -e "\n --- Disk usage ---"
	df -h /
	
	echo -e "\n --- Top 5 memory processes"
	ps aux --sort=-%mem | head -n 6

	echo -e "\n --- Endpoint Check: $URL ---"
	HTTP_CODE=$(curl -s -o /dev/null -w "%{http_code}" "$URL" || true)

	if [ "$HTTP_CODE" = "200" ]; then
		echo "STATUS: OK ($HTTP_CODE)"
	else
		echo "STATUS: FAILED ($HTTP_CODE)"
	fi
	echo "=========================================="

	
}

generate_report | tee -a "$LOG_FILE"

