cat << 'EOF' > week01-linux-health-check/README.md
# Week 1: Linux Server Health Check Script

A Bash automation script that collects key Linux system metrics (uptime, memory, root disk usage, top memory processes), checks an HTTP endpoint's availability, and logs results to `health_report.log`.

## Usage
```bash
chmod +x server_health.sh
./server_health.sh                        # Defaults to https://aws.amazon.com
./server_health.sh https://github.com     # Custom endpoint
