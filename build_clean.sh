#!/bin/bash
set -e
export ARCH=arm64 TARGET_SOC=s5e9925 LLVM=1 LLVM_IAS=1 PLATFORM_VERSION=12 ANDROID_MAJOR_VERSION=s
export PATH=/home/boris/toolchains/clang-r416183b/bin:$PATH
export CROSS=/home/boris/ref_repo/xnnnsets/toolchains/gcc/arm-gnu-toolchain-14.2.rel1-x86_64-aarch64-none-linux-gnu/bin/aarch64-none-linux-gnu-
export KBUILD_BUILD_USER="KSUN" KBUILD_BUILD_HOST="SM-S711B"
export HOSTLDFLAGS="-L/tmp/opencode/ossl3" HOSTCFLAGS="-I/usr/include"
M="make ARCH=arm64 CROSS_COMPILE=$CROSS CC=clang LLVM=1 LLVM_IAS=1 TARGET_SOC=s5e9925 PLATFORM_VERSION=12 ANDROID_MAJOR_VERSION=s"
if [ "$1" = "config" ]; then
  $M s5e9925-r11sxxx_defconfig >/dev/null
  scripts/kconfig/merge_config.sh -m .config arch/arm64/configs/custom.config arch/arm64/configs/ksu.config >/dev/null 2>&1 || true
  $M olddefconfig 2>&1 | tail -1
  grep -nE "CONFIG_(KSU=|KSU_SUSFS=|KSU_SAMSUNG|KPROBES|KRETPROBES|MODVERSIONS|LOCALVERSION|CONFIG_UH|CONFIG_RKP|CONFIG_KDP|SECURITY_DEFEX|PROCA|CONFIG_FIVE)" .config | grep -v UHID | head -30
  exit 0
fi
exec $M -j$(nproc) "$@"
