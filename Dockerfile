FROM apache/kafka:4.3.1

USER root

# 1. Update OS packages and install curl
RUN apk update && \
    apk upgrade --no-cache && \
    apk add --no-cache curl && \
    rm -rf /var/cache/apk/*

WORKDIR /opt/kafka/libs

# 2. Patch Jackson Core & Databind (to 2.22.3)
RUN rm -f jackson-core-*.jar jackson-databind-*.jar && \
    curl -fsSL -O https://repo1.maven.org/maven2/com/fasterxml/jackson/core/jackson-core/2.22.3/jackson-core-2.22.3.jar && \
    curl -fsSL -O https://repo1.maven.org/maven2/com/fasterxml/jackson/core/jackson-databind/2.22.3/jackson-databind-2.22.3.jar

# 3. Patch Jetty Security (12.0.34 -> 12.0.36)
RUN rm -f jetty-security-*.jar && \
    curl -fsSL -O https://repo1.maven.org/maven2/org/eclipse/jetty/jetty-security/12.0.36/jetty-security-12.0.36.jar

# 4. Patch JLine to 4.3.1 (Fixes CVE-2026-56740, CVE-2026-56741, CVE-2026-77422, CVE-2026-77423)
RUN rm -f jline-*.jar && \
    curl -fsSL -O https://repo1.maven.org/maven2/org/jline/jline/4.3.1/jline-4.3.1.jar

# 5. Patch lz4-java to 1.11.4 (Fixes CVE-2026-106451)
RUN rm -f lz4-java-*.jar && \
    curl -fsSL -O https://repo1.maven.org/maven2/at/yawk/lz4/lz4-java/1.11.4/lz4-java-1.11.4.jar

# 6. Patch snappy-java to 1.1.10.9 (Fixes CVE-2026-108106 & CVE-2026-93451)
RUN rm -f snappy-java-*.jar && \
    curl -fsSL -O https://repo1.maven.org/maven2/org/xerial/snappy/snappy-java/1.1.10.9/snappy-java-1.1.10.9.jar

# 7. Clean up build tools
RUN apk del curl

WORKDIR /opt/kafka
USER 1000