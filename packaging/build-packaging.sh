#!/bin/bash -e

OPENPBS_VERSION="23.06.06"
OPENPBS_FOLDER="openpbs-${OPENPBS_VERSION}"
OPENPBS_PKG="openpbs-${OPENPBS_VERSION}-source.tar.gz"
OPENPBS_DIST="openpbs-${OPENPBS_VERSION}.tar.gz"
DOWNLOAD_URL="https://github.com/openpbs/openpbs/archive/refs/tags/v${OPENPBS_VERSION}.tar.gz"

# see https://openpbs.atlassian.net/wiki/spaces/PBSPro/pages/13991940/Building+PBS+Pro+Using+rpmbuild
. /etc/os-release
if [[ "$ID" == "almalinux" ]]; then
  case "$VERSION_ID" in
    8|8.*) build_repo=powertools ;;
    9|9.*) build_repo=crb ;;
    *) echo "Unsupported AlmaLinux version: $VERSION_ID" >&2; exit 1 ;;
  esac
  dnf install -y dnf-plugins-core
  dnf config-manager --set-enabled "$build_repo"
fi

dnf install -y rpmdevtools
rpmdev-setuptree

# Install other build deps
dnf install -y gcc gcc-c++ make rpm-build autoconf automake libtool libtool-ltdl-devel hwloc-devel libX11-devel libXt-devel libedit-devel libical-devel ncurses-devel perl postgresql-devel postgresql-contrib python3-devel tcl-devel tk-devel swig zlib-devel expat-devel openssl-devel libXext libXft
dnf install -y expat libedit postgresql-server python3 sendmail sudo tcl tk libical
dnf install -y python3-pip which net-tools wget
wget -O "$OPENPBS_PKG" "$DOWNLOAD_URL"
tar xzf "$OPENPBS_PKG"

cd "$OPENPBS_FOLDER"
./autogen.sh
./configure
make dist
mv "$OPENPBS_DIST" "$HOME/rpmbuild/SOURCES/"
cp -f openpbs.spec "$HOME/rpmbuild/SPECS/"
cd "$HOME/rpmbuild/SPECS"
rpmbuild -ba --define 'pbs_release 0%{?dist}' openpbs.spec

