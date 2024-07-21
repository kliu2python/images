#!/bin/bash

# Run Appium with the android_api AVD
/opt/android-sdk/emulator/emulator -avd android_api -gpu host;$SHELL
