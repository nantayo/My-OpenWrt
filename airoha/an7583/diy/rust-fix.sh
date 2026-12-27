#!/bin/bash
set -e

# pbs05/openwrt-pon-userspace still includes the removed
# feeds/packages/lang/rust/rust-package.mk. Apply the upstream migration to
# the build system's rust-package.mk and ship the vendored crates for
# airoha-pon-daemons (see pbs05/openwrt-pon-userspace#24).
HERE=$(cd "$(dirname "$0")" && pwd)
ROOT=$(cd "$HERE/../../.." && pwd)
cd "$ROOT/openwrt"

if ! grep -q 'include $(INCLUDE_DIR)/rust-package.mk' feeds/pon_userspace/airoha-ponctl/Makefile; then
	patch -p1 -d feeds/pon_userspace < "$HERE/pon-rust.patch"
fi

mkdir -p dl
cp -f "$HERE/airoha-pon-daemons-0.3.0-vendor.tar.zst" dl/
