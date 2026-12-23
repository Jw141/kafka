FROM apache/kafka:4.4.0

USER root

# 1. Update OS packages and install curl
RUN apk update && \
    apk upgrade --no-cache && \
    apk add --no-cache curl && \
    rm -rf /var/cache/apk/*

WORKDIR /opt/kafka/libs

# 2. Patch lz4-java to 1.11.4 (Fixes CVE-2026-106451)
RUN rm -f lz4-java-*.jar && \
    curl -fsSL -O https://repo1.maven.org/maven2/at/yawk/lz4/lz4-java/1.11.4/lz4-java-1.11.4.jar

# 3. Patch snappy-java to 1.1.10.9 (Fixes CVE-2026-108106 & CVE-2026-93451)
RUN rm -f snappy-java-*.jar && \
    curl -fsSL -O https://repo1.maven.org/maven2/org/xerial/snappy/snappy-java/1.1.10.9/snappy-java-1.1.10.9.jar

# 4. Clean up build tools
RUN apk del curl

WORKDIR /opt/kafka
USER 1000