# Lingkungan build app desktop Linux untuk Ubuntu 22.04 (glibc 2.35).
# Hasil build di Ubuntu yang lebih baru (mis. 24.04/26.04) tidak jalan di 22.04 karena glibc lebih baru.
FROM ubuntu:22.04

ARG FLUTTER_VERSION=3.47.6
ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
      ca-certificates curl git unzip xz-utils zip file binutils \
      clang cmake ninja-build pkg-config libgtk-3-dev liblzma-dev libstdc++-12-dev \
      libgstreamer1.0-dev libgstreamer-plugins-base1.0-dev gstreamer1.0-plugins-good \
      libgphoto2-dev libasound2-dev libglu1-mesa \
    && rm -rf /var/lib/apt/lists/*

# Flutter dipasang sebagai root lalu dibuka aksesnya, karena build dijalankan sebagai user host (bukan root) agar
# tidak ada berkas milik root di repo.
RUN git clone --depth 1 --branch "${FLUTTER_VERSION}" https://github.com/flutter/flutter.git /opt/flutter \
    && git config --system --add safe.directory '*' \
    && /opt/flutter/bin/flutter config --no-analytics --enable-linux-desktop \
    && /opt/flutter/bin/flutter precache --linux --no-android --no-ios --no-web \
    && /opt/flutter/bin/flutter --version \
    && chmod -R a+rwX /opt/flutter

ENV PATH="/opt/flutter/bin:${PATH}"
