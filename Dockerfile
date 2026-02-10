FROM quay.io/keycloak/keycloak:26.0

COPY realm-config.json /opt/keycloak/data/import/realm-config.json

ENV JAVA_OPTS="-Xms128m -Xmx256m"

ENTRYPOINT ["/bin/sh", "-c", "/opt/keycloak/bin/kc.sh start-dev --http-port=$PORT --import-realm --hostname-strict=false"]
