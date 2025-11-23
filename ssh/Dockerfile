FROM alpine:latest

RUN apk add --no-cache openssh-server

RUN mkdir -p /run/sshd && \
    mkdir -p /root/.ssh && \
    chmod 700 /root/.ssh

COPY sshd_config /etc/ssh/sshd_config

RUN ssh-keygen -A

RUN adduser -D -s /bin/sh ftuser && \
    mkdir -p /home/ftuser/.ssh && \
    chmod 700 /home/ftuser/.ssh && \
    chown -R ftuser:ftuser /home/ftuser/.ssh

CMD ["/usr/sbin/sshd", "-D", "-e"]