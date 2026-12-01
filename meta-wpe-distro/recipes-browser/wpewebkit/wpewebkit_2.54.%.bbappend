FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

SRCBRANCH:class-devupstream = "main"
WEBKIT_GIT_URI ?= "git://github.com/WebKit/WebKit.git;protocol=https"
SRC_URI:class-devupstream = "${WEBKIT_GIT_URI};branch=${SRCBRANCH}"
# nooelint: oelint.vars.autorev oelint.append.protvars.SRCREV
SRCREV:class-devupstream = "${AUTOREV}"

# nooelint: oelint.var.order.PV oelint.append.protvars.PV
PV:class-devupstream = "trunk"

PACKAGECONFIG:remove = "speech-synthesis"

RCONFLICTS:${PN}:class-devupstream = ""

TOOLCHAIN:aarch64 = "clang"
LIBCPLUSPLUS:aarch64 = "-stdlib=libc++"
