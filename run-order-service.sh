#!/bin/bash
# Set variables
SPRING_DATASOURCE_URL=jdbc:postgresql://database-1.ckn2sg0yelvn.us-east-1.rds.amazonaws.com:5432/orderdb
SPRING_DATASOURCE_USERNAME=postgres
SPRING_DATASOURCE_PASSWORD=pass12345
SERVER_PORT=8082
EUREKA_URL=${EUREKA_CLIENT_SERVICEURL_DEFAULTZONE:-http://localhost:8761/eureka/}
MONITORING_SERVER_IP="<MONITORING_EC2_IP>"  # Replace with actual IP
OTEL_AGENT="/opt/opentelemetry/opentelemetry-javaagent.jar"

# JVM Options
JVM_OPTS="-Xms512m -Xmx1024m"
JVM_OPTS="$JVM_OPTS -XX:+UseG1GC"

# OpenTelemetry Configuration
OTEL_OPTS="-javaagent:${OTEL_AGENT}"
OTEL_OPTS="$OTEL_OPTS -Dotel.service.name=order-service"
OTEL_OPTS="$OTEL_OPTS -Dotel.traces.exporter=otlp"
OTEL_OPTS="$OTEL_OPTS -Dotel.metrics.exporter=none"
OTEL_OPTS="$OTEL_OPTS -Dotel.logs.exporter=none"
OTEL_OPTS="$OTEL_OPTS -Dotel.exporter.otlp.endpoint=http://${MONITORING_SERVER_IP}:4318"
OTEL_OPTS="$OTEL_OPTS -Dotel.exporter.otlp.protocol=http/protobuf"
OTEL_OPTS="$OTEL_OPTS -Dotel.resource.attributes=environment=production,region=aws-us-east-1"

# Run with nohup
nohup java $JVM_OPTS $OTEL_OPTS -jar order-service-1.0.0.jar \
  --spring.datasource.url=$SPRING_DATASOURCE_URL \
  --spring.datasource.username=$SPRING_DATASOURCE_USERNAME \
  --spring.datasource.password=$SPRING_DATASOURCE_PASSWORD \
  --server.port=$SERVER_PORT \
  --eureka.client.service-url.defaultZone=$EUREKA_URL \
  > /data/order-service.log 2>&1 &

echo "Order service started. PID: $!"
