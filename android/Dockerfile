FROM vnc-base:latest
Label maintainer "ljiahao@fortinet.com" 
ENV REFRESHED_AT 2023-05-17

# Switch to root user to install additional software
USER 0

ENV HOME=/home/fortinet

## Install JRE and JDK
RUN apt update && \
    apt upgrade -y && \
    apt install openjdk-17-jre -y && \
    apt install openjdk-17-jdk -y && \
    apt install curl -y && \
    curl -sL https://deb.nodesource.com/setup_16.x | bash -

## Install the tools and remove the unnecessay one
RUN apt install -y --no-install-recommends wget unzip && \
    apt clean && rm -rf /var/lib/apt/list/*

# download and install Android SDK
# https://developer.android.com/studio#command-tools
ARG ANDROID_SDK_VERSION=11076708
ENV ANDROID_SDK_ROOT /opt/android-sdk
RUN mkdir -p ${ANDROID_SDK_ROOT}/cmdline-tools && \
    wget -q https://dl.google.com/android/repository/commandlinetools-linux-${ANDROID_SDK_VERSION}_latest.zip && \
    unzip *tools*linux*.zip -d ${ANDROID_SDK_ROOT}/cmdline-tools && \
    mv ${ANDROID_SDK_ROOT}/cmdline-tools/cmdline-tools ${ANDROID_SDK_ROOT}/cmdline-tools/tools && \
    rm *tools*linux*.zip

## Install Nodejs
RUN apt update && \
    apt remove nodejs -y && \
    apt autoremove -y
RUN rm -rf /usr/local/bin/node* /usr/local/bin/npm* /etc/apt/sources.list.d/nodesource.list
RUN apt install nodejs -y && \
    apt install npm -y
RUN npm install -g n
RUN n stable
RUN npm install -g appium --unsafe-perm=true --allow-root
RUN appium driver install uiautomator2


ENV JAVA_HOME /usr/lib/jvm/java-17-openjdk-amd64
ENV PATH=${PATH}:${ANDROID_SDK_ROOT}/cmdline-tools/latest/bin:${ANDROID_SDK_ROOT}/cmdline-tools/tools/bin:${ANDROID_SDK_ROOT}/platform-tools:${ANDROID_SDK_ROOT}/emulator
# WORKAROUND: for issue https://issuetracker.google.com/issues/37137213
ENV LD_LIBRARY_PATH ${ANDROID_SDK_ROOT}/emulator/lib64:${ANDROID_SDK_ROOT}/emulator/lib64/qt/lib
# patch emulator issue: Running as root without --no-sandbox is not supported. See https://crbug.com/638180.
# https://doc.qt.io/qt-5/qtwebengine-platform-notes.html#sandboxing-support
ENV QTWEBENGINE_DISABLE_SANDBOX 1

RUN yes | sdkmanager --licenses
# Install desired Android SDK components
RUN sdkmanager "platforms;android-34" "build-tools;34.0.0" "system-images;android-34;google_apis;x86_64" "platform-tools" "system-images;android-34;default;x86_64"

# Create an Android emulator
RUN echo "no" | avdmanager create avd -n smoke_automation -k "system-images;android-34;google_apis;x86_64" -f --no-skin --cold-boot --memory 2048
RUN echo "no" | avdmanager create avd -n smoke_automation1 -k "system-images;android-34;default;x86_64" -f
RUN cp -r /root/.android/ ${HOME}/.android/

CMD ["appium", "--relaxed-security", "--default-capabilities", "{\"newCommandTimeout\": \"0\"}", "--log", "/home/fortinet/appium.log", "--base-path", "/wd/hub", "--log-level", "debug", " &; emulator", "-avd", "smoke_automation", " &; emulator", "-avd", "smoke_automation1"]
