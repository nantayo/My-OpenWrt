#!/bin/bash
set -e

# Remove old packages
rm -rf feeds/packages/net/mosdns feeds/packages/net/v2ray-geodata

# Clone new packages
git clone https://github.com/nantayo/My-Pkg clone/my-pkg
git clone https://github.com/ophub/luci-app-amlogic --single-branch --depth=1 clone/amlogic
git clone https://github.com/sbwml/luci-app-mosdns --single-branch --depth=1 clone/mosdns
git clone https://github.com/sbwml/v2ray-geodata --depth=1 feeds/packages/net/v2ray-geodata

# Adjust packages
cp -rf clone/amlogic/luci-app-amlogic feeds/luci/applications/
cp -rf clone/mosdns/geo2txt clone/mosdns/mosdns feeds/packages/net/
cp -rf clone/mosdns/luci-app-mosdns feeds/luci/applications/
cp -rf clone/my-pkg/feeds/. feeds/

# Clean packages
rm -rf clone
