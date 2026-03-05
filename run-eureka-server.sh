#!/bin/bash

# Set variables
EUREKA_PORT=${EUREKA_PORT:-8761}

# Run with nohup
nohup java -DSERVER_PORT=$EUREKA_PORT -jar eureka-server-1.0.0.jar > /data/eureka-server.log 2>&1 &

echo "Eureka server started. PID: $!"

