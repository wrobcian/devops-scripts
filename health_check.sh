#!/bin/bash

echo "========================================="
echo "SYSTEM HEALTH CHECK"
echo "Date: $(date)"
echo "Host: $(hostname)"
echo "========================================="

echo ""
echo "MEMORY:"
free -h 2>/dev/null || echo "  (free command not available on this OS)"

echo ""
echo "DISK:"
df -h / 2>/dev/null || echo "  (df command not available on this OS)"

echo ""
echo "DOCKER CONTAINERS:"
if command -v docker &> /dev/null; then
    RUNNING=$(docker ps -q 2>/dev/null | wc -l)
    echo "  Running containers: $RUNNING"
    docker ps --format "  {{.Names}}: {{.Status}}" 2>/dev/null
else
    echo "  Docker not installed"
fi

echo ""
echo "NETWORK:"
if ping -c 1 -W 2 8.8.8.8 &> /dev/null; then
    echo "  Internet: OK"
else
    echo "  Internet: FAIL"
fi

echo ""
echo "========================================="
echo "Health check complete!"
echo "========================================="