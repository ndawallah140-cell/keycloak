FROM quay.io/keycloak/keycloak:26.0

COPY realm-config.json /opt/keycloak/data/import/realm-config.json

ENTRYPOINT ["/opt/keycloak/bin/kc.sh", "start-dev", "--http-port=${PORT}", "--import-realm", "--hostname-strict=false"]
