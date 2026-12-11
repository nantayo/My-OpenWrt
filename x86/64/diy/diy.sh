#!/bin/bash

set -e

# Clone packages
git clone https://github.com/nantayo/My-Pkg clone/my-pkg
git clone https://github.com/Zerogiven-OpenWRT-Packages/luci-app-podman --single-branch --depth=1 feeds/luci/applications/luci-app-podman

# Adjust packages
mv "$(dirname "$0")/992-enable-intel-guc.patch" target/linux/x86/patches-6.12/
sed -i 's/^CONFIG_MICROCODE_LATE_FORCE_MINREV=y$/# CONFIG_MICROCODE_LATE_FORCE_MINREV is not set/' target/linux/x86/64/config-6.12
rm -rf feeds/packages/utils/crun
bash clone/my-pkg/tools/dae-diy.sh
bash clone/my-pkg/tools/mosdns-diy.sh
cp -rf clone/my-pkg/feeds/. feeds/
sed -i 's/--set=llvm.download-ci-llvm=true/--set=llvm.download-ci-llvm=false/' feeds/packages/lang/rust/Makefile

# Clean packages
rm -rf clone
