#!/bin/bash
# components/insaflu-server/install_mafft.sh
# Builds mafft 7.453 without extensions.
# make runs with CC="gcc -fcommon". mafft 7.453 defines the same globals,
# nadd among them, in several files. GCC 10 and later default to
# -fno-common, which fails the link with "multiple definition". AlmaLinux 9
# has GCC 11. -fcommon restores the old behaviour for this build only.

set -e

echo "Install mafft"
cd /software
wget --no-check-certificate -O mafft-7.453-without-extensions-src.tgz https://mafft.cbrc.jp/alignment/software/mafft-7.453-without-extensions-src.tgz
tar -zxvf mafft-7.453-without-extensions-src.tgz
rm mafft-7.453-without-extensions-src.tgz
cd /software/mafft-7.453-without-extensions/core
make clean
make CC="gcc -fcommon"
