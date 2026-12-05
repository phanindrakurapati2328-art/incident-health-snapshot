
#!/bin/bash

# Project: Linux Incident Health Snapshot
# Purpose: Collect Linux server health information for incident investigation

REPORT="${1:-/tmp/health-report.txt}"
DATE=$(date '+%Y-%m-%d %H:%M:%S')
HOST=$(hostname)

SUCCESS=0
FAILED=0

# Required commands
COMMANDS=(date hostname uptime free ps df du sort head ss)

for cmd in "${COMMANDS[@]}"; do
    if ! command -v "$cmd" >/dev/null 2>&1; then
        echo "ERROR: Required command missing: $cmd"
        exit 1
    fi
done

# Create report
if ! {
    echo "========================================"
    echo "       INCIDENT HEALTH SNAPSHOT"
    echo "========================================"
    echo "Hostname: $HOST"
    echo "Generated: $DATE"
    echo ""
} > "$REPORT"; then
    echo "ERROR: Cannot create report: $REPORT"
    exit 1
fi

# Capture each health check
capture_section() {
    local title="$1"
    shift

    {
        echo "===== $title ====="
        "$@"
        status=$?

        if [ "$status" -eq 0 ]; then
            echo "Check status: SUCCESS"
            ((SUCCESS++))
        else
            echo "Check status: FAILED (exit code $status)"
            ((FAILED++))
        fi

        echo ""
    } >> "$REPORT"
}

capture_section "SYSTEM UPTIME AND LOAD" uptime
capture_section "MEMORY USAGE" free -h
capture_section "RUNNING PROCESSES" ps aux
capture_section "DISK USAGE" df -h
capture_section "LARGEST ITEMS UNDER /var" bash -c 'du -ah /var 2>/dev/null | sort -rh | head -20'
capture_section "LISTENING NETWORK PORTS" ss -tulnp

# Execution summary
{
    echo "========================================"
    echo "           EXECUTION SUMMARY"
    echo "========================================"
    echo "Successful checks: $SUCCESS"
    echo "Failed checks: $FAILED"
    echo "Report location: $REPORT"
    echo "Completed: $(date '+%Y-%m-%d %H:%M:%S')"
} >> "$REPORT"

echo "Health snapshot completed."
echo "Successful checks: $SUCCESS"
echo "Failed checks: $FAILED"
echo "Report saved to: $REPORT"
