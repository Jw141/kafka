# Base Alpine-based Kafka image
FROM apache/kafka:4.3.1

# Switch to root to perform package updates
USER root

# Update repository indexes and upgrade all Alpine packages to their latest secure versions
RUN apk update && \
    apk upgrade --no-cache && \
    rm -rf /var/cache/apk/*

# Switch back to the non-root container user
USER 1000