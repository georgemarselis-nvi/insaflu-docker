#!/bin/bash
# components/insaflu-server/install_packages.sh
# Enables EPEL and CRB and installs the system packages every later
# step builds against. This is its own script so the tool build stages can
# start FROM the image it produces.

set -e

echo "Install package dependencies"
yum -y install epel-release dnf-plugins-core
yum config-manager --set-enabled crb

# postgis is not in the default AppStream of AlmaLinux 9: it ships only in
# the postgresql:16 module stream, which is off by default ("filtered out by
# modular filtering"). Enabling that stream keeps postgis, postgresql and
# postgresql-devel inside the AlmaLinux repositories, with no third-party
# PostgreSQL repository (PGDG).
yum -y module enable postgresql:16

packages=(
    gdal
    gdal-devel
    dos2unix
    parallel
    postgis
    postgresql-devel
    postgresql
    httpd
    httpd-tools
    httpd-devel
    mod_wsgi
    bash
    file
    binutils
    gzip
    git
    unzip
    wget
    java
    perl
    perl-devel
    perl-Time-Piece
    perl-XML-Simple
    perl-Digest-MD5
    perl-CPAN
    perl-Module-Build
    perl-File-Slurp
    "perl-Test*"
    python3
    python3-pip
    python3-devel
    gcc
    zlib-devel
    bzip2-devel
    xz-devel
    cmake
    gcc-c++
    autoconf
    bzip2
    automake
    libtool
    libjpeg-turbo-devel
    lapack-devel
    blas-devel
    suitesparse-devel
    which
    https://ftp.ncbi.nlm.nih.gov/blast/executables/blast+/2.7.1/ncbi-blast-2.7.1+-1.x86_64.rpm
)

yum -y install "${packages[@]}"
