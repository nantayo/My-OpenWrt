#!/bin/bash

set -e

# Clone packages
git clone https://github.com/nantayo/My-Pkg clone/my-pkg

# Adjust packages
bash clone/my-pkg/tools/dae-diy.sh
bash clone/my-pkg/tools/mosdns-diy.sh
cp -rf clone/my-pkg/feeds/. feeds/

# Clean packages
rm -rf clone
