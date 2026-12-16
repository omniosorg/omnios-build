#!/usr/bin/bash
#
# {{{ CDDL HEADER
#
# This file and its contents are supplied under the terms of the
# Common Development and Distribution License ("CDDL"), version 1.0.
# You may only use this file in accordance with the terms of version
# 1.0 of the CDDL.
#
# A full copy of the text of the CDDL should have accompanied this
# source. A copy of the CDDL is also available via the Internet at
# http://www.illumos.org/license/CDDL.
# }}}

# Copyright 2026 OmniOS Community Edition (OmniOSce) Association.
#
. ../../lib/build.sh

PROG=omnios-version-upgrade
VER=20261201
PKG=release/omnios-version-upgrade
SUMMARY="Stable version upgrade utility"
DESC="Utility to upgrade a system to a newer stable OmniOS release"

set_arch 64

pre_build() {
    make_install_$1
    # Override default build
    false
}

make_install() {
    typeset mandir=$DESTDIR/usr/share/man/man8

    logmsg "Generating man page"

    logcmd $MKDIR -p $mandir || logerr "-- mkdir failed"

    # The man page is generated from the usage information in the script.
    # ksh writes it to stderr and then exits with a non-zero status.
    ksh93 $SRCDIR/files/$PROG --nroff 2> $mandir/$PROG.8
    $EGREP -s '^\.SH NAME' $mandir/$PROG.8 \
        || logerr "-- man page generation failed"
}

init
prep_build
build
make_package
clean_up

# Vim hints
# vim:ts=4:sw=4:et:fdm=marker
