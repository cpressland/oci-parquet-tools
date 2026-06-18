FROM docker.io/alpine:3 AS build
ARG TARGETARCH
ARG PARQUET_TOOLS_VERSION=1.12.0

RUN apk add curl ca-certificates tar gzip

RUN curl -L -o /usr/local/bin/parquet-tools.jar \
    https://repo1.maven.org/maven2/org/apache/parquet/parquet-tools/${PARQUET_TOOLS_VERSION}/parquet-tools-${PARQUET_TOOLS_VERSION}.jar \
    && printf '#!/bin/bash\njava -jar /usr/local/bin/parquet-tools.jar "$@"\n' > /usr/local/bin/parquet-tools \
    && chmod +x /usr/local/bin/parquet-tools

FROM scratch
COPY --from=build /usr/local/bin/ /usr/local/bin/
