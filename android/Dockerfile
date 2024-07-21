FROM vnc-base:latest
Label maintainer "ljiahao@fortinet.com" 
ENV REFRESHED_AT 2024-07-20

# Switch to root user to install additional software
USER 0

ENV HOME=/home/fortinet
ADD ./scripts/ $HOME/Desktop

## Install JRE and JDK
RUN apt update && \
    apt upgrade -y && \
    apt install openjdk-17-jre -y && \
    apt install openjdk-17-jdk -y && \
    apt install curl -y && \
    curl -sL https://deb.nodesource.com/setup_16.x | bash -

RUN chmod +x $HOME/Desktop/start_android_api.desktop && \
    chmod +x $HOME/Desktop/start_google_api.desktop && \
    chmod +x $HOME/Desktop/start_google_api.sh && \
    chmod +x $HOME/Desktop/start_android_api.sh && \
    cp $HOME/Desktop/start_google_api.desktop /etc/xdg/autostart/ && \
    cp $HOME/Desktop/start_android_api.desktop /etc/xdg/autostart/

## Install the tools and remove the unnecessay one
RUN apt install -y --no-install-recommends wget unzip && \
    apt clean && rm -rf /var/lib/apt/list/*

# download and install Android SDK
# https://developer.android.com/studio#command-tools
ARG ANDROID_SDK_VERSION=11076708
ENV ANDROID_SDK_ROOT /opt/android-sdk
RUN mkdir -p /opt/android-sdk/cmdline-tools && \
    wget -q https://dl.google.com/android/repository/commandlinetools-linux-${ANDROID_SDK_VERSION}_latest.zip && \
    unzip *tools*linux*.zip -d /opt/android-sdk/cmdline-tools && \
    mv /opt/android-sdk/cmdline-tools/cmdline-tools /opt/android-sdk/cmdline-tools/tools && \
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
# WORKAROUND: for issue https://issuetracker.google.com/issues/37137213
ENV LD_LIBRARY_PATH /opt/android-sdk/emulator/lib64:/opt/android-sdk/emulator/lib64/qt/lib
ENV PATH=${PATH}:/opt/android-sdk/cmdline-tools/latest/bin:/opt/android-sdk/cmdline-tools/tools/bin:/opt/android-sdk/platform-tools:/opt/android-sdk/emulator
# patch emulator issue: Running as root without --no-sandbox is not supported. See https://crbug.com/638180.
# https://doc.qt.io/qt-5/qtwebengine-platform-notes.html#sandboxing-support
ENV QTWEBENGINE_DISABLE_SANDBOX 1

RUN yes | sdkmanager --licenses
RUN yes | sdkmanager --channel=3 emulator
# Install desired Android SDK components
RUN sdkmanager "platforms;android-34" "build-tools;34.0.0" "system-images;android-34;google_apis;x86_64" "platform-tools" "system-images;android-34;default;x86_64"

# Create an Android emulator
RUN echo "no" | avdmanager create avd -n smoke_automation -k "system-images;android-34;google_apis;x86_64" -f
RUN echo "no" | avdmanager create avd -n smoke_automation1 -k "system-images;android-34;default;x86_64" -f
RUN cp -r /root/.android/ ${HOME}/.android/

CMD ["appium","--relaxed-security", "--default-capabilities", "{\"newCommandTimeout\": \"0\"}", "--log", "/home/fortinet/appium.log", "--base-path", "/wd/hub", "--log-level", "debug"]
