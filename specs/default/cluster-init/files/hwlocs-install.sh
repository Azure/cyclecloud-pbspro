#!/bin/bash

source "${CYCLECLOUD_PROJECT_PATH}/default/files/utils.sh" || exit 1
source "${CYCLECLOUD_PROJECT_PATH}/default/files/constants.sh" || fail

PLATFORM_VERSION=$(jetpack props get os.version) || fail
PBS_VERSION=$(jetpack config pbspro.version "$DEFAULT_PBSPRO_VERSION") || fail

if [[ "${PLATFORM_VERSION%%.*}" -eq 8 && "${PBS_VERSION%%.*}" -lt 23 ]]; then
  jetpack download --project pbspro "$PBSPRO_HWLOCS_LIB_EL8" "/tmp" || fail
  yum install -y -q --allowerasing "/tmp/$PBSPRO_HWLOCS_LIB_EL8" || fail
fi