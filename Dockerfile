FROM alpine:latest AS webui
ARG WEBUI_VERSION=v1.0.1
ARG WEBUI_SHA256=0797c3d7c081665bfa876cbc78938204e1c811d5e1d09a3cb7040f365c19aa27
WORKDIR /opt
# busybox wget + tar are enough: no apk install needed in this stage
RUN wget -qO webui.tar.gz "https://github.com/johman10/flood-for-transmission/releases/download/${WEBUI_VERSION}/flood-for-transmission.tar.gz" \
    && echo "${WEBUI_SHA256}  webui.tar.gz" | sha256sum -c - \
    && tar -xzf webui.tar.gz


FROM alpine:latest
LABEL maintainer="Ludovic Logiou <ludovic.logiou@gmail.com>"
RUN apk upgrade --no-cache && \
    apk add --no-cache transmission-daemon
COPY --from=webui /opt/flood-for-transmission/ /usr/share/transmission/web/
# Transmission 4 serves its own UI from public_html by default; point it at flood-for-transmission
ENV TRANSMISSION_WEB_HOME=/usr/share/transmission/web
COPY settings.json /etc/transmission-daemon/settings.json
COPY entrypoint.sh /usr/bin/
EXPOSE 9091
ENTRYPOINT ["/usr/bin/entrypoint.sh"]
