FROM quay.io/keycloak/keycloak:26.0

ENV KEYCLOAK_ADMIN=admin
ENV KEYCLOAK_ADMIN_PASSWORD=admin

COPY realm-config.json /opt/keycloak/data/import/realm-config.json

ENTRYPOINT ["/opt/keycloak/bin/kc.sh", "start-dev", "--http-port=10000", "--import-realm", "--hostname-strict=false", "--hostname-strict-https=false"]
