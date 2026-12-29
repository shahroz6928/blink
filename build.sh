#!/bin/sh
# Builds the blink command and BlinkAnswer.app next to this script.
set -e
cd "$(dirname "$0")"
xcode-select -p >/dev/null 2>&1 || { echo "Install Apple's command line tools first: xcode-select --install"; exit 1; }
mkdir -p BlinkAnswer.app/Contents/MacOS
cp Info.plist BlinkAnswer.app/Contents/Info.plist
swiftc blink.swift -o blink
swiftc BlinkAnswer.swift -o BlinkAnswer.app/Contents/MacOS/BlinkAnswer
codesign -f -s - BlinkAnswer.app
echo "Built blink and BlinkAnswer.app"
