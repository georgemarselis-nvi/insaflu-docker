#!/bin/bash
# components/insaflu-server/install_bamtools.sh
# Builds bamtools v2.5.2.
# v2.5.1 does not compile with GCC 11, which AlmaLinux 9 uses: its merge
# comparator is not const, and GCC 11 refuses that with "comparison object
# must be invocable as const". v2.5.2 fixes it.
# The cd is explicit: in the monolithic script this block inherited
# /software as the working directory from the abricate block above it.

set -e

echo "Install bamtools"
cd /software
git clone --branch v2.5.2 https://github.com/pezmaster31/bamtools.git
cd bamtools
mkdir build
cd build
cmake3 ..
make
