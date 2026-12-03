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
#
# Copyright 2026 OmniOS Community Edition (OmniOSce) Association.

. ../../../lib/build.sh

PKG=library/python-3/jsonrpclib-315
PROG=jsonrpclib
VER=1.2.1
SUMMARY="A Python JSON-RPC over HTTP that mirrors xmlrpclib syntax"
DESC="A client and server implementation of the JSON-RPC 2.0 "
DESC+="specification, backwards compatible with version 1.0, with an "
DESC+="interface which mirrors that of the standard xmlrpc modules."

. $SRCDIR/../common.sh

init
download_source pymodules/$PROG v$VER
patch_source
prep_build
python_build
make_package
clean_up

# Vim hints
# vim:ts=4:sw=4:et:fdm=marker
