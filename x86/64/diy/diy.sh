#!/bin/bash
set -e

# Remove old packages
rm -rf feeds/packages/net/v2ray-geodata feeds/packages/utils/crun package/firmware/intel-microcode

# Clone new packages
git clone https://github.com/nantayo/My-Pkg clone/my-pkg
git clone https://github.com/sbwml/v2ray-geodata --depth=1 feeds/packages/net/v2ray-geodata
git clone https://github.com/Zerogiven-OpenWRT-Packages/luci-app-podman --single-branch --depth=1 feeds/luci/applications/luci-app-podman

# Adjust source code
mv "$(dirname "$0")/992-enable-intel-guc.patch" target/linux/x86/patches-6.12/
sed -i -e 's/^CONFIG_MICROCODE_LATE_LOADING=y$/# CONFIG_MICROCODE_LATE_LOADING is not set/' -e 's/^CONFIG_MICROCODE_LATE_FORCE_MINREV=y$/# CONFIG_MICROCODE_LATE_FORCE_MINREV is not set/' target/linux/x86/64/config-6.12

# Adjust packages
bash clone/my-pkg/tools/dae/dae-diy.sh
cp -rf clone/my-pkg/feeds/. feeds/

# Clean packages
rm -rf clone
