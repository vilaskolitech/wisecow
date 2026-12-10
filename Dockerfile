 FROM debian:bookworm-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends fortune-mod fortunes-min cowsay netcat-openbsd \
    && rm -rf /var/lib/apt/lists/*

ENV PATH="/usr/games:${PATH}"

RUN useradd --create-home --uid 10001 wisecow
WORKDIR /app
COPY wisecow.sh /app/wisecow.sh
RUN chmod +x /app/wisecow.sh && chown -R wisecow:wisecow /app
USER 10001

EXPOSE 4499
CMD ["/app/wisecow.sh"]
