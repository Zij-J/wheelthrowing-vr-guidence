# Microsoft mirror was used because Docker Hub's Eclipse Temurin pull was blocked.
FROM mcr.microsoft.com/openjdk/jdk:17-ubuntu
# These tools cover repository setup and SDK archives.
RUN apt-get update && apt-get install -y --no-install-recommends git unzip curl && rm -rf /var/lib/apt/lists/*
ENV ANDROID_HOME=/opt/android
# Android command-line tools provide sdkmanager for deterministic SDK packages.
RUN mkdir -p $ANDROID_HOME/cmdline-tools && cd /tmp && \
    curl -sLo t.zip https://dl.google.com/android/repository/commandlinetools-linux-11076708_latest.zip && \
    unzip -q t.zip && mv cmdline-tools $ANDROID_HOME/cmdline-tools/latest && rm t.zip
ENV PATH=$PATH:$ANDROID_HOME/cmdline-tools/latest/bin
RUN yes | sdkmanager --licenses >/dev/null && sdkmanager "platforms;android-36" "build-tools;36.0.0"
WORKDIR /src
