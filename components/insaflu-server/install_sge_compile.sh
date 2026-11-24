#!/bin/bash
# components/insaflu-server/install_sge_compile.sh
# Builds Open Grid Scheduler 8.1.9 into /opt/sge. The sgeadmin user and the
# queue configuration land in the main stage: install_sge_configure.sh.

set -e

echo "Setup SGE job queuing"
export SGE_ROOT=/opt/sge
groupadd -g 58 gridware
useradd -u 63 -g 58 -d ${SGE_ROOT} sgeadmin
chmod 0755 ${SGE_ROOT}
mkdir /insaflu_sge_source
cd /insaflu_sge_source
wget --no-check-certificate https://sourceforge.net/projects/gridengine/files/SGE/releases/8.1.9/sge-8.1.9.tar.gz/download -O sge-8.1.9.tar.gz
tar -zxvf sge-8.1.9.tar.gz
# glibc 2.34 on AlmaLinux 9 no longer ships the Sun RPC headers and XDR
# functions that libs/cull uses. libtirpc-devel (CRB) provides them under
# /usr/include/tirpc. aimk adds SGE_INPUT_CFLAGS to CFLAGS and
# SGE_INPUT_LDFLAGS to LFLAGS.
yum -y install csh hwloc-devel openssl-devel pam-devel libXt-devel motif motif-devel readline-devel libtirpc-devel
export SGE_INPUT_CFLAGS="-I/usr/include/tirpc"
export SGE_INPUT_LDFLAGS="-ltirpc"
cd /insaflu_sge_source/sge-8.1.9/source
# -no-secure leaves out the SSL communication layer (libs/comm/
# cl_ssl_framework.c). That code declares X509_STORE_CTX on the stack, and
# the OpenSSL 3 in AlmaLinux 9 makes that type opaque, so it does not
# compile. The SGE configuration this image ships runs without SSL
# anyway: sge_default/default/common/bootstrap sets security_mode none.
sh scripts/bootstrap.sh -no-java -no-jni -no-secure
./aimk -no-java -no-jni -no-secure
echo Y | /insaflu_sge_source/sge-8.1.9/source/scripts/distinst -local -all -noexit

rm -rf /insaflu_sge_source*
