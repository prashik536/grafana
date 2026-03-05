#!/bin/bash
# Set variables
SERVER_PORT=${SERVER_PORT:-4200}
EUREKA_URL=${EUREKA_CLIENT_SERVICEURL_DEFAULTZONE:-http://localhost:8761/eureka/}
MONITORING_SERVER_IP="<MONITORING_EC2_IP>"  # Replace with actual IP
OTEL_AGENT="/opt/opentelemetry/opentelemetry-javaagent.jar"

# JVM Options
JVM_OPTS="-Xms512m -Xmx1024m"
JVM_OPTS="$JVM_OPTS -XX:+UseG1GC"

# OpenTelemetry Configuration
OTEL_OPTS="-javaagent:${OTEL_AGENT}"
OTEL_OPTS="$OTEL_OPTS -Dotel.service.name=frontend-service"
OTEL_OPTS="$OTEL_OPTS -Dotel.traces.exporter=otlp"
OTEL_OPTS="$OTEL_OPTS -Dotel.metrics.exporter=none"
OTEL_OPTS="$OTEL_OPTS -Dotel.logs.exporter=none"
OTEL_OPTS="$OTEL_OPTS -Dotel.exporter.otlp.endpoint=http://${MONITORING_SERVER_IP}:4318"
OTEL_OPTS="$OTEL_OPTS -Dotel.exporter.otlp.protocol=http/protobuf"
OTEL_OPTS="$OTEL_OPTS -Dotel.resource.attributes=environment=production,region=aws-us-east-1"

# Run with nohup
nohup java $JVM_OPTS $OTEL_OPTS -jar frontend-angular-1.0.0.jar \
  --server.port=$SERVER_PORT \
  --eureka.client.service-url.defaultZone=$EUREKA_URL \
  > /data/frontend-service.log 2>&1 &

echo "Frontend service started. PID: $!"
