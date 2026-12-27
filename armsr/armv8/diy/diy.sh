#!/bin/bash
set -e

# Clone new packages
git clone https://github.com/ophub/luci-app-amlogic --single-branch --depth=1 clone/amlogic

# Adjust packages
cp -rf clone/amlogic/luci-app-amlogic feeds/luci/applications/
