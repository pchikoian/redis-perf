#!/bin/sh

echo "Waiting for Redis nodes to be ready..."
sleep 30

echo "Resolving hostnames to IP addresses..."
IP1=$(getent hosts redis-node-1 | awk '{ print $1 }')
IP2=$(getent hosts redis-node-2 | awk '{ print $1 }')
IP3=$(getent hosts redis-node-3 | awk '{ print $1 }')
IP4=$(getent hosts redis-node-4 | awk '{ print $1 }')
IP5=$(getent hosts redis-node-5 | awk '{ print $1 }')
IP6=$(getent hosts redis-node-6 | awk '{ print $1 }')

echo "Creating cluster with nodes:"
echo "  $IP1:6379"
echo "  $IP2:6379"
echo "  $IP3:6379"
echo "  $IP4:6379"
echo "  $IP5:6379"
echo "  $IP6:6379"

redis-cli --cluster create \
  ${IP1}:6379 \
  ${IP2}:6379 \
  ${IP3}:6379 \
  ${IP4}:6379 \
  ${IP5}:6379 \
  ${IP6}:6379 \
  --cluster-replicas 1 \
  --cluster-yes

echo "Cluster initialization complete!"
