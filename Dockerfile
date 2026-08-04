FROM apache/kafka:4.3.1

# Switch to root to update OS packages and replace JAR libraries
USER root

# 1. Update system OS packages
RUN apk update && \
    apk upgrade --no-cache && \
    apk add --no-cache curl && \
    rm -rf /var/cache/apk/*

# 2. Navigate to Kafka's library directory
WORKDIR /opt/kafka/libs

# 3. Patch Jackson Core & Jackson Databind (Upgrade from 2.21.2 -> 2.21.4)
RUN rm -f jackson-core-2.21.2.jar jackson-databind-2.21.2.jar && \
    curl -sO https://repo1.maven.org/maven2/com/fasterxml/jackson/core/jackson-core/2.21.4/jackson-core-2.21.4.jar && \
    curl -sO https://repo1.maven.org/maven2/com/fasterxml/jackson/core/jackson-databind/2.21.4/jackson-databind-2.21.4.jar

# 4. Patch Jetty Security (Upgrade from 12.0.34 -> 12.0.36)
RUN rm -f jetty-security-12.0.34.jar && \
    curl -sO https://repo1.maven.org/maven2/org/eclipse/jetty/jetty-security/12.0.36/jetty-security-12.0.36.jar

# 5. Patch JLine (Upgrade from 3.30.4 -> 4.2.1)
RUN rm -f jline-3.30.4.jar jline-*-3.30.4.jar && \
    curl -sO https://repo1.maven.org/maven2/org/jline/jline/4.2.1/jline-4.2.1.jar

# 6. Clean up curl to keep the image minimal
RUN apk del curl

# Return working directory and default non-root user
WORKDIR /opt/kafka
USER 1000