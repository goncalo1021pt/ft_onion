FROM alpine:latest

RUN apk add --no-cache tor

RUN mkdir -p /var/lib/tor/hidden_service && \
    chown -R tor:tor /var/lib/tor && \
    chmod 700 /var/lib/tor/hidden_service

COPY torrc /etc/tor/torrc

# Tor doesn't expose ports externally (it's the gateway)
# No EXPOSE needed

USER tor

CMD ["tor", "-f", "/etc/tor/torrc"]