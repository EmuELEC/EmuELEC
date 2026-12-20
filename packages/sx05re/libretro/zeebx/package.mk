# SPDX-License-Identifier: GPL-2.0-or-later
# Copyright (C) 2026-present EmuELEC (https://github.com/EmuELEC/EmuELEC)

PKG_NAME="zeebx"
PKG_VERSION="4989b6c8f1b5879179e4f0bb363aaff0fd032801"
PKG_ARCH="aarch64"
PKG_LICENSE="GPL-2.0-or-later"
PKG_SITE="https://github.com/ZeebxTeam/zeebx-emu"
PKG_URL="${PKG_SITE}.git"
PKG_DEPENDS_TARGET="toolchain cargo:host cmake:host ninja:host"
PKG_LONGDESC="Zeebx libretro core (Zeebo / Qualcomm BREW)"
PKG_TOOLCHAIN="manual"
PKG_SECTION="emuelec/libretro"

make_target() {
  # dynarmic builds its C++ part through the cmake crate
  # the cmake crate takes $CMAKE as the binary path; EmuELEC's $CMAKE carries arguments
  export CMAKE_TOOLCHAIN_FILE="${CMAKE_CONF}"
  unset CMAKE
  # target linker for cargo (cdylib deps, e.g. sevenz-rust2)
  export CARGO_TARGET_$(echo ${TARGET_NAME} | tr a-z- A-Z_)_LINKER="${CC}"
  cargo build --release --locked -p zeebx-libretro --target ${TARGET_NAME}
}

makeinstall_target() {
  mkdir -p "${INSTALL}/usr/lib/libretro"

  cp "${PKG_BUILD}/.${TARGET_NAME}/target/${TARGET_NAME}/release/libzeebx_libretro.so" \
     "${INSTALL}/usr/lib/libretro/zeebx_libretro.so"
}
