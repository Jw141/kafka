FROM apache/kafka:4.3.1

USER root

# 1. Update OS packages and install curl
RUN apk update && \
    apk upgrade --no-cache && \
    apk add --no-cache curl && \
    rm -rf /var/cache/apk/*

WORKDIR /opt/kafka/libs

# 2. Patch Jackson Core & Databind (2.21.2 -> 2.22.1)
RUN rm -f jackson-core-*.jar jackson-databind-*.jar && \
    curl -fsSL -O https://repo1.maven.org/maven2/com/fasterxml/jackson/core/jackson-core/2.22.1/jackson-core-2.22.1.jar && \
    curl -fsSL -O https://repo1.maven.org/maven2/com/fasterxml/jackson/core/jackson-databind/2.22.1/jackson-databind-2.22.1.jar

# 3. Patch Jetty Security (12.0.34 -> 12.0.36)
RUN rm -f jetty-security-*.jar && \
    curl -fsSL -O https://repo1.maven.org/maven2/org/eclipse/jetty/jetty-security/12.0.36/jetty-security-12.0.36.jar

# 4. Patch JLine to 4.2.1 (Fixes CVE-2026-56740 & CVE-2026-56741)
RUN rm -f jline-*.jar && \
    curl -fsSL -O https://repo1.maven.org/maven2/org/jline/jline/4.2.1/jline-4.2.1.jar

# 5. Clean up build tools
RUN apk del curl

WORKDIR /opt/kafka
USER 1000