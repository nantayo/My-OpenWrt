#!/bin/bash

set -e

# Clone packages
git clone https://github.com/nantayo/My-Pkg clone/my-pkg
git clone https://github.com/ophub/luci-app-amlogic --single-branch --depth=1 clone/amlogic

# Adjust packages
bash clone/my-pkg/tools/mosdns-diy.sh
cp -rf clone/my-pkg/feeds/. feeds/
cp -rf clone/amlogic/luci-app-amlogic feeds/luci/applications/

# Clean packages
rm -rf clone
