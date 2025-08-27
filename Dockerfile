FROM bitnami/spark:3.5.0

WORKDIR /opt/app
COPY target/*-shaded.jar /opt/app/app.jar
COPY scripts/entrypoint.sh /opt/app/entrypoint.sh
RUN chmod +x /opt/app/entrypoint.sh

ENTRYPOINT ["/opt/app/entrypoint.sh"]
