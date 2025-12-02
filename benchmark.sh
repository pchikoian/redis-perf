#!/bin/bash

echo "========================================"
echo "Redis Cluster Performance Test"
echo "========================================"
echo ""

# Wait for cluster to be ready
echo "Checking cluster status..."
docker exec redis-node-1 redis-cli --cluster check redis-node-1:6379

echo ""
echo "========================================"
echo "Running SET/GET benchmark (100k ops)"
echo "========================================"
docker exec redis-node-1 redis-benchmark -h redis-node-1 -p 6379 -t set,get -n 100000 -c 50 --cluster -q

echo ""
echo "========================================"
echo "Running with pipelining (100k ops)"
echo "========================================"
docker exec redis-node-1 redis-benchmark -h redis-node-1 -p 6379 -t set,get -n 100000 -c 50 -P 16 --cluster -q

echo ""
echo "========================================"
echo "Running PING benchmark (50k ops)"
echo "========================================"
docker exec redis-node-1 redis-benchmark -h redis-node-1 -p 6379 -t ping -n 50000 -c 50 --cluster -q

echo ""
echo "========================================"
echo "Cluster Info"
echo "========================================"
docker exec redis-node-1 redis-cli -c cluster info

echo ""
echo "Done!"
