#!/bin/bash

# To rebuild OpenPBS RPMs, run one of these commands from the repository root
# with Docker or Podman available:

# ```bash
# ./packaging/container-rpmbuild.sh 8  # AlmaLinux 8
# ./packaging/container-rpmbuild.sh 9  # AlmaLinux 9 (also the default if omitted)
# ```
# Otherwise, use ./docker-package.sh to package the project with prebuilt RPMs.

alma_version="${1-9}"
if [[ $# -gt 1 || ( "$alma_version" != "8" && "$alma_version" != "9" ) ]]; then
  echo "Usage: $0 [8|9] (default: 9)" >&2
  exit 2
fi

if command -v docker >/dev/null 2>&1; then
  runtime=docker
elif command -v podman >/dev/null 2>&1; then
  runtime=podman
else
  echo "Install Docker or Podman to build RPMs with this script." >&2
  exit 1
fi

"$runtime" run -v "$(pwd):/source" -v "$(pwd)/blobs:/root/rpmbuild/RPMS/x86_64" -ti "docker.io/library/almalinux:$alma_version" /bin/bash -e /source/packaging/build-packaging.sh
