#!/bin/bash

# Run this from the repo root if you need to rebuild the AlmaLinux 9 OpenPBS RPMs.
# Otherwise, use ./docker-package.sh to package the project with prebuilt RPMs.

if command -v docker >/dev/null 2>&1; then
  runtime=docker
elif command -v podman >/dev/null 2>&1; then
  runtime=podman
else
  echo "Install Docker or Podman to build RPMs with this script." >&2
  exit 1
fi

"$runtime" run -v "$(pwd):/source" -v "$(pwd)/blobs:/root/rpmbuild/RPMS/x86_64" -ti docker.io/library/almalinux:9 /bin/bash -e /source/packaging/build-packaging.sh
