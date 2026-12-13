# 3DTwinHOMat · © 2026 Oliver Tesch · T3SCH.digital
# Home Assistant baut dieses Image auf dem Gerät (BUILD_VERSION aus config.yaml).
# Ohne Home Assistant: docker compose (compose.yaml im Wurzelordner) setzt BUILD_VERSION selbst.
# Das Basis-Image steht fest hier: Der Supervisor setzt BUILD_FROM sonst auf sein eigenes Image mit s6-overlay,
# das neben dem Init des Supervisors nicht startet („can only run as pid 1“) und kein Java enthält.
FROM eclipse-temurin:25-jre
ARG BUILD_VERSION=0.25.0
# Gebautes Paket aus dem öffentlichen Release dieses Repositorys; PAKET ersetzt die Adresse für Tests.
ARG PAKET=https://github.com/Weitenbummler/3dtwinhomat-ha/releases/download/v${BUILD_VERSION}/3DTwinHOMat-${BUILD_VERSION}-server.tar
ADD ${PAKET} /tmp/3dtwinhomat.tar
RUN tar -xf /tmp/3dtwinhomat.tar -C /opt \
    && mv /opt/3dtwinhomat-* /opt/3dtwinhomat \
    && rm /tmp/3dtwinhomat.tar
COPY start.sh /start.sh
RUN chmod 755 /start.sh
CMD ["/start.sh"]
