# syntax=docker/dockerfile:1

# Сборка тем внутри Debian. На выходе — только готовое дерево тем,
# без .deb-пакета.
FROM debian:bookworm-slim AS build

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        ca-certificates \
        inkscape \
        make \
        optipng \
        python3 \
        python3-venv \
    && rm -rf /var/lib/apt/lists/*

# pysassc с libsass 3.6.6 — та же версия, которой собран CSS в репозитории.
RUN python3 -m venv /opt/sass \
    && /opt/sass/bin/pip install --no-cache-dir libsass==0.23.0
ENV PATH="/opt/sass/bin:${PATH}"

WORKDIR /build
COPY . .

RUN make buildthemes

# Минимальный образ с результатом. При запуске копирует готовое дерево
# usr/share/themes в /out (обычно это bind mount).
FROM alpine:3.20 AS export

COPY --from=build /build/usr/share/themes /usr/share/themes
COPY docker/export-themes.sh /usr/local/bin/export-themes
RUN chmod +x /usr/local/bin/export-themes

VOLUME ["/out"]
ENTRYPOINT ["/usr/local/bin/export-themes"]
CMD ["/out"]
