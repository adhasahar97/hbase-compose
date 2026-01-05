FROM eclipse-temurin:11-jdk

ENV HBASE_VERSION=2.5.7
ENV HBASE_HOME=/opt/hbase
ENV PATH=$PATH:$HBASE_HOME/bin

RUN apt-get update && apt-get install -y --no-install-recommends \
    curl \
    procps \
    && rm -rf /var/lib/apt/lists/*

RUN curl -fSL "https://archive.apache.org/dist/hbase/${HBASE_VERSION}/hbase-${HBASE_VERSION}-bin.tar.gz" -o /tmp/hbase.tar.gz \
    && tar -xzf /tmp/hbase.tar.gz -C /opt \
    && mv /opt/hbase-${HBASE_VERSION} ${HBASE_HOME} \
    && rm /tmp/hbase.tar.gz

COPY conf/hbase-site.xml ${HBASE_HOME}/conf/hbase-site.xml

WORKDIR ${HBASE_HOME}

EXPOSE 16000 16010 16020 16030 2181

CMD ["bin/hbase", "master", "start"]
