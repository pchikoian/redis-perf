# Redis Cluster Performance Testing

This setup creates a 6-node Redis cluster (3 masters + 3 replicas) for performance testing.

## Quick Start

1. **Start the cluster:**
   ```bash
   docker-compose up -d
   ```

2. **Verify cluster status:**
   ```bash
   docker exec redis-node-1 redis-cli -c cluster info
   docker exec redis-node-1 redis-cli -c cluster nodes
   ```

3. **Run performance tests:**
   ```bash
   ./benchmark.sh
   ```

## Manual Performance Testing

Run redis-benchmark against the cluster:

```bash
# Basic benchmark
docker exec redis-node-1 redis-benchmark -h redis-node-1 -p 6379 -c 50 -n 10000

# Test specific operations
docker exec redis-node-1 redis-benchmark -h redis-node-1 -p 6379 -t set,get -c 50 -n 100000

# Test with pipelining
docker exec redis-node-1 redis-benchmark -h redis-node-1 -p 6379 -c 50 -n 100000 -P 16

# Connect to cluster from host machine (use localhost)
redis-benchmark -h localhost -p 6379 -c 50 -n 100000 --cluster
```

## Cluster Details

- **Nodes:** 6 (3 masters, 3 replicas)
- **Ports:** 6379-6384 (client), 16379-16384 (cluster bus)
- **Network:** redis-cluster (bridge)
- **Data persistence:** Enabled with AOF

## Stopping the Cluster

```bash
docker-compose down
```

To remove all data volumes:
```bash
docker-compose down -v
```

## Monitoring

Check cluster health:
```bash
docker exec redis-node-1 redis-cli --cluster check redis-node-1:6379
```

View logs:
```bash
docker-compose logs -f
```
