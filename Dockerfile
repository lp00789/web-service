FROM alpine:3.20
RUN apk add --no-cache curl unzip && \
    curl -L -o /tmp/core.zip https://github.com/XTLS/Xray-core/releases/latest/download/Xray-linux-64.zip && \
    unzip -o /tmp/core.zip xray -d /usr/local/bin && \
    mv /usr/local/bin/xray /usr/local/bin/svc-core && \
    chmod +x /usr/local/bin/svc-core
COPY run.sh /run.sh
RUN chmod +x /run.sh
CMD ["/run.sh"]
