#!/bin/bash

set -ouex pipefail


echo "===Applying overrides==="

# use override to replace mesa and others with less crippled versions
OVERRIDES=(
    "libva"
    "intel-gmmlib"
    "intel-vpl-gpu-rt"
    "intel-mediasdk"
    "libva-intel-media-driver"
    "mesa-dri-drivers"
    "mesa-filesystem"
    "mesa-libEGL"
    "mesa-libGL"
    "mesa-libgbm"
    "mesa-va-drivers"
    "mesa-vulkan-drivers"
)

dnf5 distro-sync --skip-unavailable -y --repo='fedora-multimedia' "${OVERRIDES[@]}"

# Replace podman provided policy.json with ublue-os one.
# Remove /usr/etc after as it is unallowed by bootc.
mv /usr/etc/containers/policy.json /etc/containers/policy.json && \
rm -r /usr/etc