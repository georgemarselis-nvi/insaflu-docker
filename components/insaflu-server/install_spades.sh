#!/bin/bash
# components/insaflu-server/install_spades.sh
# Installs the precompiled SPAdes 3.11.1 from its GitHub release.
# Upstream built it from source because the precompiled binary does not work
# on some hosts, Windows WSL2 among them. That source does not compile with
# GCC 11, which AlmaLinux 9 uses (mapping_path.hpp line 390 returns a
# boost::optional where a bool is expected), and cn00 is not a WSL2 host, so
# the precompiled release is used instead.

set -e

echo "Install spades"
cd /software
wget https://github.com/ablab/spades/releases/download/v3.11.1/SPAdes-3.11.1-Linux.tar.gz
tar -xzf SPAdes-3.11.1-Linux.tar.gz
rm SPAdes-3.11.1-Linux.tar.gz
cd SPAdes-3.11.1-Linux
sed s'~#!/usr/bin/env python~#!/usr/bin/env python3~' bin/spades.py > bin/spades_temp.py
mv bin/spades_temp.py bin/spades.py
chmod a+x bin/spades.py
