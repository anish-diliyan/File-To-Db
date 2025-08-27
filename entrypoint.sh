#!/usr/bin/env bash
set -euo pipefail

APP_CLASS=${APP_CLASS:-FileToDbMain}
APP_JAR=${APP_JAR:-/opt/app/app.jar}
SPARK_IMAGE=${SPARK_IMAGE:-${POD_IMAGE:-}}

# Forward args to spark-submit
exec /opt/bitnami/spark/bin/spark-submit \
  --master local[*] \
  --deploy-mode client \
  --class "${APP_CLASS}" \
  "${APP_JAR}" "$@"
