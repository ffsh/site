FROM debian:trixie-slim

ARG DEBIAN_FRONTEND=noninteractive

COPY docker/install-dependencies.sh /tmp/install-dependencies.sh
RUN chmod 0755 /tmp/install-dependencies.sh \
	&& /tmp/install-dependencies.sh \
	&& rm /tmp/install-dependencies.sh

COPY docker/local-entrypoint.sh /usr/local/bin/gluon-entrypoint
RUN chmod 0755 /usr/local/bin/gluon-entrypoint

VOLUME ["/gluon"]
WORKDIR /gluon

ENTRYPOINT ["/usr/local/bin/gluon-entrypoint"]