#!/bin/bash
set -e

# Remove old packages
rm -rf feeds/packages/net/mosdns feeds/packages/net/v2ray-geodata feeds/packages/utils/crun

# Clone new packages
git clone https://github.com/nantayo/My-Pkg clone/my-pkg
git clone https://github.com/sbwml/luci-app-mosdns --single-branch --depth=1 clone/mosdns
git clone https://github.com/sbwml/v2ray-geodata --depth=1 feeds/packages/net/v2ray-geodata
git clone https://github.com/Zerogiven-OpenWRT-Packages/luci-app-podman --single-branch --depth=1 feeds/luci/applications/luci-app-podman

# Adjust source code
mv "$(dirname "$0")/992-enable-intel-guc.patch" target/linux/x86/patches-6.12/
sed -i 's/^CONFIG_MICROCODE_LATE_FORCE_MINREV=y$/# CONFIG_MICROCODE_LATE_FORCE_MINREV is not set/' target/linux/x86/64/config-6.12
sed -i 's/--set=llvm.download-ci-llvm=true/--set=llvm.download-ci-llvm=false/' feeds/packages/lang/rust/Makefile

# Adjust packages
bash clone/my-pkg/tools/dae-diy.sh
cp -rf clone/mosdns/geo2txt clone/mosdns/mosdns feeds/packages/net/
cp -rf clone/mosdns/luci-app-mosdns feeds/luci/applications/
cp -rf clone/my-pkg/feeds/. feeds/

# Clean packages
rm -rf clone
