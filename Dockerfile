FROM alpine:3.20

RUN apk add --no-cache curl unzip ca-certificates

ARG XRAY_VERSION=v26.11.9
RUN curl -fsSL -o /tmp/xray.zip \
      "https://github.com/XTLS/Xray-core/releases/download/${XRAY_VERSION}/Xray-linux-64.zip" \
 && unzip -o /tmp/xray.zip -d /opt/xray xray geoip.dat geosite.dat \
 && chmod +x /opt/xray/xray \
 && rm /tmp/xray.zip

COPY start.sh /start.sh
RUN chmod +x /start.sh

EXPOSE 8080
CMD ["/start.sh"]
