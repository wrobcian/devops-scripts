#!/bin/bash

echo "Docker Cleanup Script"
echo "====================="

echo ""
echo "BEFORE:"
echo "  Images: $(docker images -q | wc -l)"
echo "  Stopped containers: $(docker ps -aq --filter status=exited | wc -l)"

read -p "Continue with cleanup? (y/n): " confirm
if [ "$confirm" != "y" ]; then
    echo "Cancelled."
    exit 0
fi

docker container prune -f
docker image prune -f
docker volume prune -f

echo ""
echo "AFTER:"
echo "  Images: $(docker images -q | wc -l)"
echo "  Containers: $(docker ps -aq | wc -l)"
echo ""
echo "Cleanup complete!"