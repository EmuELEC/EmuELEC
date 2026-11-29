# SPDX-License-Identifier: GPL-2.0
# Copyright (C) 2026-present Team CoreELEC (https://coreelec.org)

PKG_NAME="s9082c-aml"
PKG_VERSION="1.0.0"
PKG_SHA256="76736533e41e862e65b8742f23ebebc5d5749ef6aa6b2cfe65d867cfffd647a5"
PKG_ARCH="arm aarch64"
PKG_LICENSE="GPL"
PKG_SITE="https://github.com/Neur-alx/s9082c-linux-driver"
PKG_URL="https://github.com/Neur-alx/s9082c-linux-driver/archive/refs/tags/v${PKG_VERSION}.tar.gz"
PKG_DEPENDS_TARGET="toolchain linux"
PKG_NEED_UNPACK="${LINUX_DEPENDS}"
PKG_LONGDESC="SmartChip S9082C / S9082xs SDIO Wi-Fi driver for Amlogic platforms"
PKG_IS_KERNEL_PKG="yes"
PKG_TOOLCHAIN="manual"

pre_make_target() {
  unset LDFLAGS
}

make_target() {
  make -C $(kernel_path) \
    M=${PKG_BUILD} \
    ARCH=${TARGET_KERNEL_ARCH} \
    KSRC=$(kernel_path) \
    CROSS_COMPILE=${TARGET_KERNEL_PREFIX} \
    USER_MODULE_NAME=s9082c \
    modules
}

makeinstall_target() {
  mkdir -p ${INSTALL}/$(get_full_module_dir)/${PKG_NAME}
  find ${PKG_BUILD}/ -name \*.ko -not -path '*/\.*' -exec cp {} ${INSTALL}/$(get_full_module_dir)/${PKG_NAME} \;
  mkdir -p ${INSTALL}/usr/lib/modprobe.d
  cp ${PKG_BUILD}/s9082c.conf ${INSTALL}/usr/lib/modprobe.d/
}
