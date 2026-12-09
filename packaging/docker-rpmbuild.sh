#!/bin/bash

if command -v docker; then
  docker run -v $(pwd):/source -v $(pwd)/blobs:/root/rpmbuild/RPMS/x86_64 -ti  almalinux:9 /bin/bash -e /source/packaging/build-packaging.sh
else
  echo "`docker` binary not found. Install docker to build RPMs with this script"
fi
