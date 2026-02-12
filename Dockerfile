FROM alpine:3.19

ARG PROXY_VERSION=0.9.4

RUN apk add --no-cache build-base linux-headers curl tar \
  && curl -L "https://github.com/3proxy/3proxy/archive/refs/tags/${PROXY_VERSION}.tar.gz" -o 3proxy.tar.gz \
  && tar -xzf 3proxy.tar.gz \
  && cd "3proxy-${PROXY_VERSION}" \
  && make -f Makefile.Linux \
  && install -m 0755 bin/3proxy /usr/local/bin/3proxy \
  && cd / \
  && rm -rf "3proxy-${PROXY_VERSION}" 3proxy.tar.gz \
  && apk del build-base linux-headers curl tar

RUN adduser -D -H -s /sbin/nologin proxyuser
COPY 3proxy.cfg /etc/3proxy.cfg

EXPOSE 1080
USER proxyuser
ENTRYPOINT ["3proxy", "/etc/3proxy.cfg"]
