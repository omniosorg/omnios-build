<a href="https://omnios.org">
<img src="https://omnios.org/OmniOSce_logo.svg" height="128">
</a>

# Release Notes for OmniOSce v11 r151054

## r151054ch (2026-12-21)
Weekly release for w/c 21st of December 2026.
> This update requires a reboot

### Security Fixes

- [curl(1)](https://man.omnios.org/curl) has been updated to version 8.24.0,
  fixing [multiple security issues](https://curl.se/docs/vuln-8.22.0.html).

- [vim(1)](https://man.omnios.org/vim) has been updated to version 9.2.1541,
  fixing
  [multiple security issues](https://github.com/vim/vim/security/advisories).

- `PyYAML` has been updated to version 6.0.5, fixing a denial of service
  through very long base 60 integers
  ([CVE-2026-142207](https://www.cve.org/CVERecord?id=CVE-2026-142207)).

- Updated AMD CPU microcode to 20261210.

- Updated Intel CPU microcode to 20261110.

### Other Changes

- `pcre2` has been updated to version 10.50.

- Fixed two problems in the `ena` network driver, used on Amazon EC2. A
  device did not always recover after a reset, and a late completion of a
  timed out admin command could be written to a stale buffer.

- `zoneadm attach -u` for `ipkg` and `lipkg` zones now updates the whole
  zone to match the global zone. Previously it only installed the global
  zone's version of `entire`, which failed if the zone's illumos packages were
  older, and packages outside the incorporations were not updated.

- `zoneadmd` now posts sysevents when a zone changes state, and `libzonecfg`
  when a zone's configuration changes. `libstmf` now posts a sysevent when an
  administrative operation completes.

<br>

---

## r151054cf (2026-12-10)
Weekly release for w/c 7th of December 2026.
> This is a non-reboot update

### Security Fixes

- `dbus` has been updated to version 1.16.6, fixing
  [vulnerabilities](https://gitlab.freedesktop.org/dbus/dbus/-/blob/dbus-1.16.6/NEWS)
  in the handling of replies to method calls.

- `xz` has been updated to version 5.8.5, fixing
  [several flaws](https://github.com/tukaani-project/xz/blob/v5.8.5/NEWS).

<br>

---

## r151054ce (2026-12-01)
Weekly release for w/c 30th of November 2026.
> This update requires a reboot

### Security Fixes

- The NFS server did not check the lengths of the fields within an NFSv3 file
  handle against the size of the buffers that they are copied into. A remote,
  unauthenticated attacker could use a crafted file handle to write chosen
  data to a chosen kernel address
  ([CVE-2026-113880](https://www.cve.org/CVERecord?id=CVE-2026-113880)). The
  NFSv4 file handle decoder has been hardened in the same way - see
  [illumos 18612](https://www.illumos.org/issues/18612).

- Fixed several memory safety flaws in STREAMS processing which could be
  combined by an unprivileged local user to read and modify kernel memory and
  gain root privileges. The `timod` module did not validate option offsets in
  `T_UNITDATA_REQ` messages, the `I_FDINSERT` ioctl accepted a negative
  control buffer length, and `audit_sock()` could read beyond the end of a
  message when auditing was enabled
  ([CVE-2026-114586](https://www.cve.org/CVERecord?id=CVE-2026-114586)) - see
  [illumos 18648](https://www.illumos.org/issues/18648) and
  [illumos 18759](https://www.illumos.org/issues/18759).

- A single self-encapsulated (IP-in-IP with identical inner and outer
  addresses) TCP SYN sent to a listening port could cause the system to panic
  or hang
  ([CVE-2026-134177](https://www.cve.org/CVERecord?id=CVE-2026-134177)) - see
  [illumos 18740](https://www.illumos.org/issues/18740).

- ICMP error generation for fragmented IPv4 packets that encapsulate IPv4 or
  IPv6 could read freed kernel memory
  ([CVE-2026-115530](https://www.cve.org/CVERecord?id=CVE-2026-115530)) - see
  [illumos 18604](https://www.illumos.org/issues/18604).

- A truncated SCTP `INIT` chunk could cause four bytes of kernel memory to be
  returned to a remote sender, or the system to panic
  ([CVE-2026-115532](https://www.cve.org/CVERecord?id=CVE-2026-115532)) - see
  [illumos 18606](https://www.illumos.org/issues/18606).

- An out-of-bounds read in the handling of inbound ICMPv6 Packet Too Big
  messages could disclose kernel memory to local users through the destination
  cache
  ([CVE-2026-115531](https://www.cve.org/CVERecord?id=CVE-2026-115531)) - see
  [illumos 18605](https://www.illumos.org/issues/18605).

- A race in the SMB client driver could result in a use after free of an open
  file's control block
  ([CVE-2026-16344](https://www.cve.org/CVERecord?id=CVE-2026-16344)) - see
  [illumos 18019](https://www.illumos.org/issues/18019).

- Fixed several vulnerabilities in bhyve and its in-kernel `viona` network
  device which could be exploited by a privileged user in a guest. A guest
  could panic the host through a short VLAN-tagged frame when firewall rules
  apply to its datalink
  ([CVE-2026-136233](https://www.cve.org/CVERecord?id=CVE-2026-136233)), have
  host kernel memory used as virtqueue descriptor data
  ([CVE-2026-136232](https://www.cve.org/CVERecord?id=CVE-2026-136232)), or
  read and write memory of the `bhyve` process outside the guest
  ([CVE-2026-136234](https://www.cve.org/CVERecord?id=CVE-2026-136234) and
  [CVE-2026-136237](https://www.cve.org/CVERecord?id=CVE-2026-136237)) - see
  [illumos 18622](https://www.illumos.org/issues/18622),
  [illumos 18634](https://www.illumos.org/issues/18634),
  [illumos 18636](https://www.illumos.org/issues/18636) and
  [illumos 18641](https://www.illumos.org/issues/18641).

- A privileged user in a non-global zone with access to the `viona` device,
  such as a bhyve-branded zone, could attach a `viona` instance to a datalink
  belonging to another zone and bypass network isolation between zones
  ([CVE-2026-136238](https://www.cve.org/CVERecord?id=CVE-2026-136238)) - see
  [illumos 18645](https://www.illumos.org/issues/18645).

- [vim(1)](https://man.omnios.org/vim) has been updated to version 9.2.1373,
  fixing
  [multiple security issues](https://github.com/vim/vim/security/advisories).

- `expat` has been updated to version 2.11.0, fixing
  [three vulnerabilities](https://github.com/libexpat/libexpat/blob/R_2_11_0/expat/Changes).
  These are an over-read in the decoder for unknown encodings
  ([CVE-2026-124317](https://www.cve.org/CVERecord?id=CVE-2026-124317)),
  symlink attacks against `xmlwf -d`
  ([CVE-2026-128241](https://www.cve.org/CVERecord?id=CVE-2026-128241)), and
  isolated UTF-16 surrogates being passed to application handlers
  ([CVE-2026-134703](https://www.cve.org/CVERecord?id=CVE-2026-134703)).

- `zstd` has been updated to version 1.6.0, fixing
  [multiple memory safety issues](https://github.com/facebook/zstd/releases/tag/v1.6.0)
  ([CVE-2026-124851](https://www.cve.org/CVERecord?id=CVE-2026-124851)).

- `PyYAML` has been updated to version 6.0.4, fixing a denial of service
  through exponential expansion of YAML merge keys.

- `OpenSSL` has been updated to version 3.5.10, fixing
  [multiple vulnerabilities](https://openssl-library.org/news/vulnerabilities/).

- The legacy OpenSSL 1.1.1 and 1.0.2 packages have been patched to fix
  [CVE-2026-35189](https://www.cve.org/CVERecord?id=CVE-2026-35189),
  [CVE-2026-107493](https://www.cve.org/CVERecord?id=CVE-2026-107493) and
  [CVE-2026-107496](https://www.cve.org/CVERecord?id=CVE-2026-107496).
  OpenSSL 1.1.1 has also been patched for
  [CVE-2026-84786](https://www.cve.org/CVERecord?id=CVE-2026-84786).

### Other Changes

- bhyve block devices backed by raw disk devices, rather than ZFS volumes,
  could suffer from very poor I/O performance and intermittent I/O errors -
  see [illumos 18540](https://www.illumos.org/issues/18540).

- bhyve could miscalculate the length of an I/O vector when splitting it - see
  [illumos 18535](https://www.illumos.org/issues/18535).

<br>

---

## r151054cd (2026-11-23)
Weekly release for w/c 23rd of November 2026.
> This is a non-reboot update

### Security Fixes

- `OpenJDK` packages have been updated to versions 1.8.514-01, 11.0.33.1+1,
  17.0.21.1+2 and 21.0.13.1+2, incorporating the fixes from the
  [2026/11/17](https://openjdk.org/groups/vulnerability/advisories/2026-11-17)
  OpenJDK vulnerability advisory.

- `git` has been updated to version 2.50.2, fixing
  [multiple vulnerabilities](https://github.com/git/git/blob/v2.50.2/Documentation/RelNotes/2.50.2.adoc).
  A crafted repository could execute code during a recursive clone
  ([CVE-2026-111760](https://www.cve.org/CVERecord?id=CVE-2026-111760)),
  and a merge with many conflicts could corrupt the heap
  ([CVE-2026-105437](https://www.cve.org/CVERecord?id=CVE-2026-105437)).
  Other fixes cover path traversal through a server-advertised branch
  name, reading of arbitrary paths by `fast-import`, and crashes from
  crafted signatures and binary patches
  ([CVE-2026-113408](https://www.cve.org/CVERecord?id=CVE-2026-113408),
  [CVE-2026-114466](https://www.cve.org/CVERecord?id=CVE-2026-114466),
  [CVE-2026-114467](https://www.cve.org/CVERecord?id=CVE-2026-114467),
  [CVE-2026-114469](https://www.cve.org/CVERecord?id=CVE-2026-114469)).

- `dbus` has been updated to version 1.16.4, fixing
  [denial of service flaws](https://gitlab.freedesktop.org/dbus/dbus/-/blob/dbus-1.16.4/NEWS)
  through which a local user could crash the system bus or make it
  busy-loop, or stall a server using the `nonce-tcp` transport
  ([CVE-2026-120749](https://www.cve.org/CVERecord?id=CVE-2026-120749),
  [CVE-2026-128987](https://www.cve.org/CVERecord?id=CVE-2026-128987),
  [CVE-2026-128886](https://www.cve.org/CVERecord?id=CVE-2026-128886)).

- `7zip` has been updated to version 26.06, fixing
  [several bugs and vulnerabilities](https://www.7-zip.org/history.txt),
  including a heap buffer overflow when extracting a crafted multi-volume
  CAB archive
  ([CVE-2026-125742](https://www.cve.org/CVERecord?id=CVE-2026-125742)).

- `lz4` has been updated to version 1.11.1, fixing an out-of-bounds write
  during high compression that was introduced in version 1.11.0; see the
  [upstream release notes](https://github.com/lz4/lz4/releases/tag/v1.11.1).

### Other Changes

- The time zone database has been updated to version 2026f.

<br>

---

## r151054cb (2026-11-09)
Weekly release for w/c 09th of November 2026.
> This update requires a reboot if the `system/bhyve` package is installed

### Security Fixes

- Fixed two flaws in the bhyve device emulation which could allow a privileged
  user in a guest to crash the bhyve process, or potentially to execute code
  in that process on the host. The xHCI device re-read the size of its event
  ring from guest memory
  ([CVE-2026-101309](https://www.cve.org/CVERecord?id=CVE-2026-101309)),
  and the framebuffer device did not validate the display resolution set by
  the guest
  ([CVE-2026-101311](https://www.cve.org/CVERecord?id=CVE-2026-101311)).

- Fixed a flaw in the bhyve instruction emulator, left by the earlier fix for
  [CVE-2026-102916](https://www.cve.org/CVERecord?id=CVE-2026-102916),
  which allowed a privileged user in a guest to panic the host by issuing a
  `REP` string instruction with an invalid address.

- `expat` has been updated to version 2.10.0, fixing
  [multiple vulnerabilities](https://github.com/libexpat/libexpat/blob/R_2_10_0/expat/Changes)
  in the XML parser, including denial of service and memory corruption
  through crafted input
  ([CVE-2026-113351](https://www.cve.org/CVERecord?id=CVE-2026-113351),
  [CVE-2026-115506](https://www.cve.org/CVERecord?id=CVE-2026-115506),
  [CVE-2026-117610](https://www.cve.org/CVERecord?id=CVE-2026-117610),
  [CVE-2026-118370](https://www.cve.org/CVERecord?id=CVE-2026-118370),
  [CVE-2026-102633](https://www.cve.org/CVERecord?id=CVE-2026-102633) and
  [CVE-2026-77214](https://www.cve.org/CVERecord?id=CVE-2026-77214)).

- `zlib` has been updated to version 1.4, which includes
  [a number of fixes](https://zlib.net/ChangeLog.txt) for handling invalid data
  and for excessive CPU consumption in the CRC-32 combine functions
  ([CVE-2026-27171](https://www.cve.org/CVERecord?id=CVE-2026-27171)).

- [rsync(1)](https://man.omnios.org/rsync) has been updated to version 3.5.2,
  fixing
  [multiple security issues](https://download.samba.org/pub/rsync/NEWS#3.5.2)
  including a denial of service of the sender by a malicious receiver
  ([CVE-2026-119741](https://www.cve.org/CVERecord?id=CVE-2026-119741))
  and a stack overflow in the daemon.

- `ntpsec` has been updated to version 1.2.6, fixing
  [multiple vulnerabilities](https://gitlab.com/NTPsec/ntpsec/-/blob/NTPsec_1_2_6/NEWS.adoc)
  including flaws which allowed a remote attacker to crash `ntpd` when
  it is acting as an NTS server
  ([CVE-2026-102486](https://www.cve.org/CVERecord?id=CVE-2026-102486) and
  [CVE-2026-102483](https://www.cve.org/CVERecord?id=CVE-2026-102483)),
  and out-of-bounds accesses in reference clock drivers
  ([CVE-2026-102484](https://www.cve.org/CVERecord?id=CVE-2026-102484),
  [CVE-2026-102485](https://www.cve.org/CVERecord?id=CVE-2026-102485) and
  [CVE-2026-18321](https://www.cve.org/CVERecord?id=CVE-2026-18321)).

- `Python` has been updated to version 3.13.18, fixing
  [multiple security issues](https://docs.python.org/release/3.13.18/whatsnew/changelog.html)
  including a race in the cleanup of `tempfile.TemporaryDirectory` which could
  delete files outside the temporary directory
  ([CVE-2026-12345](https://www.cve.org/CVERecord?id=CVE-2026-12345)).
  The `ssl` module also now rejects certificate chains containing the
  compromised eMudhra intermediate CA keys.

- `OpenJDK` packages have been updated to versions 1.8.512-09, 11.0.33+10,
  17.0.21.0.3+1 and 21.0.13.0.3+1, incorporating the fixes from the
  [2026/10/20](https://openjdk.org/groups/vulnerability/advisories/2026-10-20),
  [2026/10/21](https://openjdk.org/groups/vulnerability/advisories/2026-10-21)
  and
  [2026/10/24](https://openjdk.org/groups/vulnerability/advisories/2026-10-24)
  OpenJDK vulnerability advisories.

- Fixed a flaw in [gpatch(1)](https://man.omnios.org/gpatch) which could
  create a file outside the working directory when reverse-applying a patch
  which deletes that file
  ([CVE-2026-115207](https://www.cve.org/CVERecord?id=CVE-2026-115207)).

- `7zip` has been updated to version 26.05, which fixes
  [several bugs and vulnerabilities](https://www.7-zip.org/history.txt).

### Other Changes

- bhyve now supports a `virtio-scsi` device, which uses USCSI to pass through
  host SCSI devices, with support for multiple targets, task management
  functions and configurable I/O processing parameters. See
  [bhyve_config(5)](https://man.omnios.org/bhyve_config) for details.

- Fixed two bugs in the 9P file sharing support in bhyve. Guests using the
  9P2000 or 9P2000.u protocols were told that symbolic links were plain files,
  and non-root users in a guest were denied access to any file with a
  non-trivial ACL.

- `lz4` has been updated to version 1.11.0, fixing data corruption in ring
  buffer decoding and in rare cases of streaming compression. See the
  [upstream release notes](https://github.com/lz4/lz4/releases/tag/v1.11.0)
  for the full list of changes.

<br>

---

## r151054by (2026-10-21)
Weekly release for w/c 19th of October 2026.
> This is a non-reboot update

### Security Fixes

- The CA certificate bundle has been updated to the one from Mozilla NSS
  3.131.1. This removes the `emSign ECC Root CA - G3`, `emSign Root CA - C1`
  and `emSign ECC Root CA - C3` root certificates following the compromise
  of intermediate certificates issued under them.

- `brotli` has been updated to version 1.2.1, addressing
  [CVE-2026-111497](https://www.cve.org/CVERecord?id=CVE-2026-111497).

## r151054bw (2026-10-07)
Weekly release for w/c 05th of October 2026.
> This update requires a reboot

### Security Fixes

- Fixed a flaw in the bhyve instruction emulator which allowed a privileged
  user in a guest to panic the host by issuing a `REP MOVS` or `REP STOS`
  instruction against the local APIC
  ([CVE-2026-102916](https://www.cve.org/CVERecord?id=CVE-2026-102916)).

- Fixed several vulnerabilities in system daemons whose doors are accessible
  to unprivileged local users. A local user could exhaust kernel memory by
  repeatedly passing file descriptors to `nscd`
  ([CVE-2026-104112](https://www.cve.org/CVERecord?id=CVE-2026-104112)),
  crash `ipmgmtd`, `nwamd` or `reparsed`
  ([CVE-2026-104113](https://www.cve.org/CVERecord?id=CVE-2026-104113),
  [CVE-2026-104114](https://www.cve.org/CVERecord?id=CVE-2026-104114) and
  [CVE-2026-104115](https://www.cve.org/CVERecord?id=CVE-2026-104115)),
  change the persistent IPMP configuration through `ipmgmtd`
  ([CVE-2026-104117](https://www.cve.org/CVERecord?id=CVE-2026-104117)),
  or disrupt `zonestat` in other zones and discover which zones are running
  ([CVE-2026-104116](https://www.cve.org/CVERecord?id=CVE-2026-104116)).

- Fixed two issues in the [inotify(7)](https://man.omnios.org/inotify)
  facility which could reveal the timing of another user's file activity.
  Adding a watch now requires a descriptor that is open for reading, and
  reads and writes on a FIFO no longer generate events.

- Fixed a kernel panic due to a stack overflow in the event that too many
  inotify watches were placed on the same vnode.

- `pcre2` has been updated to version 10.49, fixing
  [multiple security issues](https://github.com/PCRE2Project/pcre2/blob/pcre2-10.49/ChangeLog)
  including a read past the end of a buffer during matching
  ([CVE-2025-58050](https://www.cve.org/CVERecord?id=CVE-2025-58050)).

- [iperf3(1)](https://man.omnios.org/iperf3) has been updated to version
  3.22, fixing
  [multiple vulnerabilities](https://github.com/esnet/iperf/blob/3.22/RELNOTES.md)
  including a remote use-after-free in the server and heap buffer overflows
  in authentication
  ([CVE-2026-101283](https://www.cve.org/CVERecord?id=CVE-2026-101283),
  [CVE-2026-101276](https://www.cve.org/CVERecord?id=CVE-2026-101276) and
  [CVE-2025-54349](https://www.cve.org/CVERecord?id=CVE-2025-54349)).

- `Python` has been updated to version 3.13.16, fixing
  [multiple security issues](https://docs.python.org/release/3.13.16/whatsnew/changelog.html)
  including a flaw in the `tarfile` extraction filters which could allow a
  crafted archive to modify files outside the destination directory
  ([CVE-2026-82049](https://www.cve.org/CVERecord?id=CVE-2026-82049)).

### Other Changes

- The time zone database has been updated to version 2026e.

<br>

---

## r151054bv (2026-10-02)
Weekly release for w/c 28th of September 2026.
> This is a non-reboot update

### Security Fixes

- `expat` has been updated to version 2.8.5, fixing a UTF-16 decoding flaw in
  the XML parser which could allow malformed input to reach the application
  ([CVE-2026-93990](https://www.cve.org/CVERecord?id=CVE-2026-93990)).

- `OpenSSL` has been updated to version 3.5.9, fixing
  [multiple vulnerabilities](https://openssl-library.org/news/vulnerabilities/)
  including a heap memory disclosure in DTLS handshake retransmission
  ([CVE-2026-84782](https://www.cve.org/CVERecord?id=CVE-2026-84782)).

<br>

---

## r151054bu (2026-09-24)
Weekly release for w/c 21st of September 2026.
> This is a non-reboot update

### Security Fixes

- [gzip(1)](https://man.omnios.org/gzip) has been updated to version 1.15,
  fixing an out-of-bounds read -
  ([CVE-2026-41992](https://www.cve.org/CVERecord?id=CVE-2026-41992)).

### Other Changes

- [rsync(1)](https://man.omnios.org/rsync) has been updated to version 3.5.1,
  fixing several path handling regressions from 3.5.0. See the
  [upstream release notes](https://download.samba.org/pub/rsync/NEWS#3.5.1)
  for the full list of changes.

<br>

---

## r151054bt (2026-09-18)
Weekly release for w/c 14th of September 2026.
> This is a non-reboot update

### Security Fixes

- [vim(1)](https://man.omnios.org/vim) has been updated to version 9.2.1014,
  fixing
  [multiple security issues](https://github.com/vim/vim/security/advisories).

- `libxml2` has been updated to version 2.15.4, fixing
  [multiple security issues](https://gitlab.gnome.org/GNOME/libxml2/-/releases/v2.15.4)
  including out-of-bounds memory accesses and integer overflows in the XML
  parser.

- `libxslt` has been updated to version 1.1.45, fixing multiple
  vulnerabilities in the XSLT engine. These comprise use-after-free issues
  in the XPath and namespace handling code
  ([CVE-2024-55549](https://www.cve.org/CVERecord?id=CVE-2024-55549) and
  [CVE-2025-24855](https://www.cve.org/CVERecord?id=CVE-2025-24855)), and
  type confusion issues which could cause a crash or memory corruption when
  processing a crafted stylesheet
  ([CVE-2025-7424](https://www.cve.org/CVERecord?id=CVE-2025-7424) and
  [CVE-2025-11731](https://www.cve.org/CVERecord?id=CVE-2025-11731)).

- `xz` has been updated to version 5.8.4, fixing a buffer overflow when
  decoding an index that contains no records
  ([CVE-2026-34743](https://www.cve.org/CVERecord?id=CVE-2026-34743)) and an
  invalid memory access in the decoder following a failed memory allocation
  ([GHSA-5qpq-xqfv-j9pg](https://github.com/tukaani-project/xz/security/advisories/GHSA-5qpq-xqfv-j9pg)).

### Other Changes

- The time zone database has been updated to version 2026d.

- The default `libxml2` is now from the 2.15 series, which uses the soname
  `libxml2.so.16` in place of the `libxml2.so.2` used by the 2.13 series.
  Version 2.13.9 is still delivered in the `library/libxml2` package, so
  binaries linked with `libxml2.so.2` keep working.

- `libxml2` is now built with `-D_REENTRANT` so that it uses the per-thread
  `errno`. Without this, error codes could be mixed up between threads in a
  multi-threaded program.

- `libxslt` no longer provides the XSLT debugger interface or support for
  loading extension modules as dynamic plugins, matching the upstream
  defaults since version 1.1.43. The `xslHandleDebugger`, `xslAddCall`,
  `xslDropCall`, `xsltSetDebuggerCallbacks` and `xsltSetDebuggerStatus`
  symbols are no longer exported by `libxslt.so.1`.

<br>

---

## r151054bs (2026-09-10)
Weekly release for w/c 7th of September 2026.
> This update requires a reboot

### Security Fixes

- [curl(1)](https://man.omnios.org/curl) has been updated to version 8.22.0,
  fixing [multiple security issues](https://curl.se/docs/vuln-8.21.0.html).

- `libxml2` has been updated to version 2.13.9, fixing
  [multiple security issues](https://gitlab.gnome.org/GNOME/libxml2/-/releases/v2.13.9)
  including out-of-bounds memory accesses and integer overflows in the XML
  parser.

- `expat` has been updated to version 2.8.4, fixing multiple vulnerabilities
  in the XML parser, including denial of service through crafted input
  ([CVE-2026-66046](https://www.cve.org/CVERecord?id=CVE-2026-66046),
  [CVE-2026-76641](https://www.cve.org/CVERecord?id=CVE-2026-76641),
  [CVE-2026-76956](https://www.cve.org/CVERecord?id=CVE-2026-76956) and
  [CVE-2026-76957](https://www.cve.org/CVERecord?id=CVE-2026-76957)).

- `libpcap` has been updated to version 1.10.7, fixing
  [multiple vulnerabilities](https://github.com/the-tcpdump-group/libpcap/blob/libpcap-1.10.7/CHANGES)
  in the BPF packet filter interpreter.

- `7zip` has been updated to version 26.03, which includes a fix for a
  heap-based buffer overflow in the XZ decompressor
  ([CVE-2026-14266](https://www.cve.org/CVERecord?id=CVE-2026-14266)).

- Updated Intel CPU microcode to 20260812.

<br>

---

## r151054bq (2026-08-25)
Weekly release for w/c 24th of August 2026.
> This update requires a reboot

### Security Fixes

- `OpenSSL` has been updated to version 3.5.8, fixing
  [multiple vulnerabilities](https://openssl-library.org/news/vulnerabilities/).

- [rsync(1)](https://man.omnios.org/rsync) has been updated to version 3.5.0,
  resolving
  [multiple security issues](https://download.samba.org/pub/rsync/NEWS#3.5.0).

- `expat` has been updated to version 2.8.3, fixing an out-of-bounds read in
  the XML parser
  ([CVE-2026-72522](https://www.cve.org/CVERecord?id=CVE-2026-72522)).

- `OpenJDK` packages have been updated to versions 1.8.504-01, 11.0.32.1+1,
  17.0.20.1+1 and 21.0.12.1+1, incorporating the fixes from the
  [2026/07/21](https://openjdk.org/groups/vulnerability/advisories/2026-07-21)
  and
  [2026/08/18](https://openjdk.org/groups/vulnerability/advisories/2026-08-18)
  OpenJDK vulnerability advisories.

- Updated AMD CPU microcode to 20260724.

### Other Changes

- The [ccid(4D)](https://man.omnios.org/ccid) driver mistakenly treated smart
  card readers which perform automatic parameter selection from the ATR as
  requiring parameters to be set before a card could be powered on, preventing
  some readers from working -
  see [illumos 15086](https://www.illumos.org/issues/15086).

- `OpenJDK` 21 incorrectly determined that the system did not support IPv6,
  causing Java applications to run in IPv4-only mode.

- The loadable builtin modules for [bash(1)](https://man.omnios.org/bash)
  were missing from the package due to a silent build failure, and the
  default search path for loadable builtins did not include the directory
  to which they are delivered. The modules are now shipped once again.

<br>

---

## r151054bj (2026-07-08)
Weekly release for w/c 06th of July 2026.
> This update requires a reboot

### Security Fixes

- The `ZFS_IOC_USERSPACE_MANY` ioctl truncated a 64-bit output buffer size to
  a 32-bit integer for the kernel allocation, which could result in a smaller
  allocation than expected and a subsequent kernel buffer overrun
  ([CVE-2026-49429](https://www.cve.org/CVERecord?id=CVE-2026-49429)) -
  see [illumos 18207](https://www.illumos.org/issues/18207).

- The `zfs` ioctl interface could mis-parse corrupt nvlists supplied from
  userland, triggering a kernel panic -
  see [illumos 18206](https://www.illumos.org/issues/18206).

- An integer overflow in the `poll(4D)` driver's handling of a large `nfds`
  value could bypass the buffer size check and result in a kernel heap
  overflow
  ([CVE-2026-35384](https://www.cve.org/CVERecord?id=CVE-2026-35384)) -
  see [illumos 18003](https://www.illumos.org/issues/18003).

- The `dld` ioctl framework performed a second `copyin(9F)` of data that had
  already been copied in by its callers, creating a time-of-check/time-of-use
  race in which userland could substitute different data after validation -
  see [illumos 18020](https://www.illumos.org/issues/18020).

- The SCTP `INIT ACK` chunk parameter parser did not fully validate address
  list parameters, allowing a crafted `INIT ACK` chunk to trigger kernel
  memory corruption - see [illumos 18117](https://www.illumos.org/issues/18117).

- [curl(1)](https://man.omnios.org/curl) has been updated to version 8.21.0,
  fixing [multiple security issues](https://curl.se/docs/vuln-8.21.0.html).

- `expat` has been updated to version 2.8.2, addressing multiple security
  issues in the XML parser.

- [rsync(1)](https://man.omnios.org/rsync) has been updated to version 3.4.4,
  resolving
  [multiple security issues](https://download.samba.org/pub/rsync/NEWS#3.4.4).

### Other Changes

- `perl` now uses gcc to link extension module instead of driving the
  illumos linker directly. The illumos linker is still used but using
  `gcc` allows for the proper insertion of required modules into the
  link path.

- The `mpt_sas` driver failed to issue writes larger than 1MB -
  see [illumos 5012](https://www.illumos.org/issues/5012).

- [scsi_vhci(4D)](https://man.omnios.org/scsi_vhci) can now be configured
  to use a different load balancing policy for individual logical units -
  see [illumos 17773](https://www.illumos.org/issues/17773).

<br>

---

## r151054bf (2026-06-12)
Weekly release for w/c 8th of June 2026.
> This update requires a reboot

### Security Fixes

* OpenSSL Has been updated to version 3.6.3, fixing multiple vulnerabilities.

* Updated Intel CPU microcode to 20260512

* 7zip updated to version 26.01

### Other Changes

* Bhyve leaked some CPU leafs on AMD that could cause some recent Linux
  guests to panic on a divide-by-zero.

* Some zone brands were unable to install images compressed with 'xz'; this
  has been corrected.

<br>

---

## r151054bc (2026-05-22)
Weekly release for w/c 18th of May 2026.
> This update requires a reboot

### Security Fixes

* Fixed two vulnerabilities in the SCTP socket ioctl path -
  see [illumos 18118](https://www.illumos.org/issues/18118).

* Fixed a kernel panic due to a stack overflow in the event that too many
  inotify watches were placed on the same vnode.

* [curl(1)](https://man.omnios.org/curl) has been updated to version 8.2.0
  fixing [multiple security issues](https://curl.se/docs/vuln-8.19.0.html).

* [rsync(1)](https://man.omnios.org/rsync) has been updated to version 3.4.3
  resolving
  [multiple security issues](https://download.samba.org/pub/rsync/NEWS#3.4.3).

### Other Changes

* [swprintf(3c)](https://man.omnios.org/swprintf) functions were incorrectly
  writing multibyte characters according to the `LC_CTYPE` of the current
  locale.

* [zonestat(1)](https://man.omnios.org/zonestat) was not honouring a provided
  list of zones (the `-z` option), instead always printing all zones.

<br>

---

## r151054az (2026-04-29)
Weekly release for w/c 27th of April 2026.
> This update requires a reboot

### Security Fixes

- openssl 3 has been updated to version 3.5.6, addressing
  [multiple vulnerabilities](https://www.openssl-library.org/news/vulnerabilities-3.5/index.html).

- The legacy openssl 1.0 and 1.1 packages have also been updated to address
  vulnerabilities.

- Perl has been updated to version 5.40.4.

### Other Changes

- Bhyve virtio-console devices now defer additional configuration until after
  the guest reports it is ready. This resolves an interoperability problem with
  windows guests.

- The timezone database has been updated.

- `mdb` has been updated to support the loading of kernel crash dumps from
  OmniOS releases later than r151054.

<br>

---

## r151054at (2026-03-16)
Weekly release for w/c 16th of March 2026.
> This update requires a reboot

### Security Fixes

* Intel CPU microcode updated to version 20260227.

* Curl updated to version 8.19.0.

### Other Changes

* Various updates and fixes to the `vioscsi` driver.

* Setting the `bootnext` attribute in a bhyve-branded zone would cause the
  zone to fail to boot.

* `lpsched` would dump core when using the traditional printing system.

<br>

---

## r151054am (2026-01-29)
Weekly release for w/c 26th of January 2026.
> This update requires a reboot

### Security Fixes

* AMD CPU microcode has been updated to version 20251202.

* OpenSSL updated to version 3.5.5

* OpenSSH was failing to generate login audit events.

### Other Changes

* Various Zen5 CPUs now have the RDSEED instruction re-enabled if they are
  running sufficiently new microcode.

* AMX-equipped CPUs had excessive stack size requirements in order to
  successfully store floating-point register state. That has been remedied.

* The GNU make utility previously contained a hard-coded compiler version in
  its default `CXX` variable.

* A rarely occurring buffer overflow in rsyslog related to JSON encoding has
  been fixed.

<br>

---

## r151054ak (2026-01-13)
Weekly release for w/c 12th of January 2026.
> This update requires a reboot

### Security Fixes

* Curl updated to version 8.18.0.

* The bhyve mouse driver could de-reference a NULL pointer in some
  circumstances.

### Other Changes

* SMB Active Directory joins now fall back to seting the machine password via
  LDAP if kerberos fails. Many AD sites block kerberos for this.

* NVMe devices used as a system boot device would previously end up with a
  single I/O queue, limiting performance.

* NVMe devices could incorrectly return an error on queue saturation that
  is interpreted by ZFS as a device failure.

* The IP Filter fragment cache table could become corrupt, resulting in a
  kernel panic.

<br>

---

## r151054ad (2025-11-26)
Weekly release for w/c 24th of November 2025.
> This update requires a reboot

### Security Fixes

* Update Intel CPU microcode to 20251111.

* Update AMD CPU microcode to 20250729.

* Disable the faulty `RDSEED` instruction on vulnerable Zen5 processors.

### Other Changes

* Under specific circumstances, transactions in the ZFS transaction log could
  be replayed out of order following an unexpected system restart, potentially
  resulting in data corruption.

* Unloading the `softmac` driver could result in a system panic.

* Fix for a NFS client regression with macOS 14 server.

* `git` updated to version 2.49.1

* `OpenJDK` packages updated to versions 1.8.472-08, 11.0.29+7, 17.0.17+10 and
  21.0.9+10.

* `Python` updated to version 3.13.9.

<br>

---

## r151054v (2025-10-01)
Weekly release for w/c 29th of September 2025.
> This is a non-reboot update

### Security Fixes

* OpenSSL updated to version 3.5.4

* Unsupported OpenSSL 1.0 and 1.1 packages updated to mitigate CVE-2025-9230

* Curl updated to version 8.16.0

* Expat updated to version 2.7.2

* OpenJDK packages updated to versions 1.8.462-08, 11.0.28+6, 17.0.16+8
  and 21.0.8+9

<br>

---

## r151054r (2025-09-04)
Weekly release for w/c 1st of September 2025.
> This update requires a reboot

### Changes

* SMB failed to authenticate to Windows Server 2025.

* Systems which map the linear framebuffer above 32-bits caused dboot to
  overwrite arbitrary memory, often resulting in a system which did not boot.

* The `rge` driver could access device statistics before the chip was set up.

* The `rge` driver would mistakenly bind to a Realtek BMC device.

<br>

---

## r151054q (2025-08-28)
Weekly release for w/c 25th of August 2025.
> This update requires a reboot

### Security Fixes

* Openssl updated to version 3.5.2.

### Other Changes

* The DHCP client has gained support for the _interface MTU_ option.

* The performance of [gethrtime(3C)](https://man.omnios.org/man3c/gethrtime)
  has been improved through use of the comm page.

* The nvme driver has been updated to work around some device quirks.

* The bhyve `virtio-cons` virtual device did not work; this has been remedied.

<br>

---

## r151054i (2025-07-03)
Weekly release for w/c 30th of June 2025.
> This update requires a reboot

### Security Fixes

* `openssl` has been updated to version 3.5.1, fixing a low severity CVE.

* `sudo` has been updated to version 1.9.17p1, fixing two CVEs.

### Other Changes

* The behaviour of the `FD_CLOFORK` flag (introduced in r151054) has been
  changed so that the flag is unset on file descriptors upon exec(1). This is
  a deviation from the POSIX standard but the change has been made on a number
  of operating systems including \*BSD and Solaris - see
  https://austingroupbugs.net/view.php?id=1851

* It was not possible to install an lx zone if the darwinsys `file` command
  was installed and selected via mediator.

* [pkg(1)](https://man.omnios.org/man1/pkg) honours a new environment variable
  `PKG_SUCCESS_ON_NOP` that causes it to exit with a status code of 0 instead
  of 4 when no changes are necessary to satisfy the proposed plan.

* [ed(1)](https://man.omnios.org/man1/ed) would segfault when asked to write
  an empty file.

<br>

---

## r151054e (2025-06-04)
Weekly release for w/c 2nd of June 2025.
> This update requires a reboot

### Security Fixes

* `curl` updated to version 8.14.0

* Intel CPU microcode updated to version 20250512

* OpenJDK packages updated to versions 1.8.452-09, 11.0.27+6, 17.0.15+6 and
  21.0.7+6

* `screen` updated to fix CVE-2025-46802, CVE-2025-46804, CVE-2025-46805

* `libxml2` updated to version 2.13.8.

<br>

---

Stable and Long-Term-Supported (LTS) Release, 5th of May 2025

`uname -a` shows `omnios-r151054-6ad70ba62c`

r151054 release repository: https://pkg.omnios.org/r151054/core

## Upgrade Notes

Upgrades are supported from the r151046, r151050 and r151052 releases only. If
upgrading from an earlier version, upgrade in stages, referring to the table at
<https://omnios.org/upgrade>.

The `grub` boot loader is no longer supported as of this release. Please ensure
that you have migrated to the new boot loader prior to upgrading.

## New features since r151052

### System Features

* Python has been upgraded to version 3.13, replacing version 3.12 used in the
  previous release.

* OmniOS userland (that is, the packages that come from the
  [omnios-build](https://github.com/omniosorg/omnios-build/tree/r151054)
  repository) are now built with gcc version 14.

* When an SMF service fails to exec a service or helper, it now records a
  message to reflect that in the service log file.

### Commands and Command Options

* The legacy portable 7-zip package (p7zip) has been replaced with a native
  7zip package.

* It is now possible to replace the system `file` command with the third party
  darwinsys variant via a mediator. Installing the `system/file` package will
  automatically select the darwinsys variant, and you can switch back to the
  illumos one by uninstalling the package or manually setting the mediator
  as follows:
  ```
  pfexec pkg set-mediator -I illumos file
  ```

* Snoop can now decode RFC8106 DNS options.

* The `pcidb` utility now intuits which tables to search from the provided
  filter if not are specified.

* `mkfs_pcfs` now supports sector sizes other than 512 bytes.

* The [modunload(8)](https://man.omnios.org/modunload) command can now take a
  module name as a parameter.

* `nc` has a new `-B` flag to attempt to bypass the IPsec policy and force
  clear text.

* `nvmeadm` has additional support for retrieving log pages from supported
  devices.

* The new `developer/dtc` package provides a device tree compiler.

### Modular debugger

* Improved support for working with anonymous structs and unions.

* The `::dis` command now supports physical addresses via a new `-p` flag.

* THe `::printf` command now supports VLA strings.

* Commands to display stack traces now support additional options to display
  type data (`-t`), stack sizes (`-s`) and raw addresses (`-n`).

* Stack traces involving calls to functions that the compilers knows do not
  return now include more symbol information, and information that is more
  accurate.

* New `::bitx` dcmd to extra or set a range of bits in a value.

### Libraries and Library Functions

* OpenSSL 3 is now built with native API compatibility. In prior releases,
  it was built with compatibility for the OpenSSL 1.1.1 API to ease transition.
  In case of problems building older software, the previous behaviour can be
  selected by adding `-DOPENSSL_API_COMPAT=10101` to the compiler arguments.

* `libmagic.so.1` is now available via the `library/libmagic` package.

* The [fdclose(3C)](https://man.omnios.org/fdclose) function has been added to
  libc.

* [dprintf(3C)](https://man.omnios.org/printf.3c) and
  [vdprintf(3C)](https://man.omnios.org/vprintf.3c) functions from POSIX 2008
  added.

* The POSIX 2024 [wcslcat(3C)](https://man.omnios.org/wcslcat) and
  [wcslcpy(3C)](https://man.omnios.org/wcslcpy) have been added to libc.

* The POSIX 2024 [getlocalename_l(3C)](https://man.omnios.org/getlocalename_l)
  function has been added to libc.

* [posix_spawn(3C)](https://man.omnios.org/posix_spawn) now supports the
  `POSIX_SPAWN_SETSID` flag introduced in POSIX 2024.

* Added [posix_spawn_file_actions_addchdir(3C) and posix_spawn_file_actions_addfchdir(3C)](https://man.omnios.org/posix_spawn_file_actions_addchdir)
  from POSIX 2024.

* The [secure_getenv(3C)](https://man.omnios.org/secure_getenv) function from
  POSIX 2024 has been added.

* POSIX 2024 added some functions to
  [<stdlib.h>](https://man.omnios.org/stdlib.h). These functions were already
  supported in OmniOS but the header has been updated to place them in the
  correct scope with respect to the selected standard.

* The C23 [<stdbit.h>](https://man.omnios.org/stdbit.h) header and supporting
  functions have been added.

* Added [ptimespec_getres(3C)](https://man.omnios.org/timespec_getres) and
  the `TIME_MONOTONIC`, `TIME_ACTIVE` and `TIME_ACTIVE_THREAD` time bases
  from C23, and a new illumos-specific `CLOCK_THREAD_ACTIVE_USR` base.

### Zones

* VNICs passed into zones can now access more interface properties that
  previously showed up as `?`.

### LX zones

* Fix for incorrect ELF header parsing that, in some cases, lead to binaries
  in LX zones running with the incorrect stack size.

### Bhyve

* The packaged bhyve UEFI firmware is now based on upstream EDK-II version
  202411.

* Bhyve supports AMD performance counters.

* Improvements to CPUID data exposed to guests.

* Bhyve now supports an experimental virtual TPM via the `swtpm` package
  (available in the omnios-extra package repository).

### Package Management

* There is now a short flag for the long `--temp-be-activate` flag. `-t` can
  be used instead.

### Hardware Support

* Improved support for processor C-States on AMD processors resulting in lower
  power consumption when idling.

* The zen UMC driver has been updated with support for decoding items in DF
  revision 4.2.

* Initial kernel support for Strix Halo and Krackan AMD parts.

* Update PCI classes and capabilities to PCI version 1.18.

### Developer Features

* The gcc compilers no longer bundle "fixed" headers. These were not required
  when building software and could shadow fixes in OmniOS system headers.

* gcc has been updated to allow the %j and %z length modifiers in kernel code.

* The OmniOS build framework now recognises the `XPG7` and `XPG8` standards as
  arguments to the `set_standard` statement.

* When building OmniOS packages it is now possible to use the new `-M` option
  to temporarily override the mirror from which sources are fetched.

* The vim C syntax files have been updated to recognise illumos-specific
  signal names.

### Deprecated features

* The `grub` boot loader is deprecated and has been removed in the r151054
  release. It will be supported in r151046 for the full LTS time frame, up to
  May 2026. If you have not yet migrated to the new boot loader, and would like
  assistance, please
  [get in touch](https://omnios.org/about/contact).

* OpenSSL 1.0.x and 1.1.1 are deprecated and reached end-of-support at the end
  of 2019 and in September 2023 respectively.
  OmniOS has transitioned to OpenSSL 3 and still ships older versions for
  backwards compatibility, but these are maintained solely on a best-efforts
  basis. If possible, recompile software to use OpenSSL 3.

* Python 2 is now end-of-life and will not receive any further updates. The
  `python-27` package is still available for backwards compatibility but will
  be maintained only on a best-efforts basis.

### Package changes

| Package | Old Version | New Version |
| :------ | :---------- | :---------- |
| **compress/7zip** | _New_ | 24.9
| compress/gzip | 1.13 | 1.14
| compress/lzip | 1.24.1 | 1.25
| ~~compress/p7zip~~ | 16.2 | _Removed_
| compress/xz | 5.6.2 | 5.8.1
| compress/zstd | 1.5.6 | 1.5.7
| database/sqlite-3 | 3.46.1 | 3.49.1
| **developer/aarch64-build-tools** | _New_ | 11
| developer/build/libtool | 2.4.7 | 2.5.4
| ~~developer/gcc7~~ | 7.5.0 | _Removed_
| developer/gnu-binutils | 2.43.1 | 2.44
| developer/swig | 4.2.1 | 4.3.0
| developer/versioning/git | 2.46.3 | 2.49.0
| developer/versioning/mercurial | 6.8.1 | 7.0
| ~~driver/x11/winlock~~ | 0.5.11 | _Removed_
| editor/vim | 9.1.652 | 9.1.1202
| file/gnu-coreutils | 9.5 | 9.6
| library/glib2 | 2.82.1 | 2.82.5
| library/libidn | 1.42 | 1.43
| **library/libmagic** | _New_ | 5.46
| library/libtool/libltdl | 2.4.7 | 2.5.4
| library/lzlib | 1.14 | 1.15
| library/mpfr | 4.2.1 | 4.2.2
| library/nghttp2 | 1.63.0 | 1.65.0
| library/nspr | 4.35 | 4.36
| library/pcre2 | 10.44 | 10.45
| ~~library/python-3/asn1crypto-312~~ | 1.5.1 | _Removed_
| **library/python-3/asn1crypto-313** | _New_ | 1.5.1
| ~~library/python-3/attrs-312~~ | 24.2.0 | _Removed_
| **library/python-3/attrs-313** | _New_ | 25.3.0
| ~~library/python-3/cffi-312~~ | 1.17.0 | _Removed_
| **library/python-3/cffi-313** | _New_ | 1.17.1
| ~~library/python-3/coverage-312~~ | 7.6.1 | _Removed_
| **library/python-3/coverage-313** | _New_ | 7.7.1
| ~~library/python-3/crossenv-312~~ | 1.4.0 | _Removed_
| **library/python-3/crossenv-313** | _New_ | 1.5.0
| ~~library/python-3/cryptography-312~~ | 43.0.0 | _Removed_
| **library/python-3/cryptography-313** | _New_ | 44.0.2
| ~~library/python-3/idna-312~~ | 3.7 | _Removed_
| **library/python-3/idna-313** | _New_ | 3.10
| ~~library/python-3/js-regex-312~~ | 1.0.1 | _Removed_
| **library/python-3/js-regex-313** | _New_ | 1.0.1
| ~~library/python-3/jsonrpclib-312~~ | 0.4.3.3 | _Removed_
| **library/python-3/jsonrpclib-313** | _New_ | 0.4.3.4
| ~~library/python-3/jsonschema-312~~ | 4.17.3 | _Removed_
| **library/python-3/jsonschema-313** | _New_ | 4.17.3
| ~~library/python-3/meson-312~~ | 1.5.1 | _Removed_
| **library/python-3/meson-313** | _New_ | 1.7.0
| ~~library/python-3/orjson-312~~ | 3.10.7 | _Removed_
| **library/python-3/orjson-313** | _New_ | 3.10.16
| ~~library/python-3/packaging-312~~ | 24.2 | _Removed_
| **library/python-3/packaging-313** | _New_ | 24.2
| ~~library/python-3/pip-312~~ | 24.2 | _Removed_
| **library/python-3/pip-313** | _New_ | 25.0.1
| ~~library/python-3/pycodestyle-312~~ | 2.12.1 | _Removed_
| **library/python-3/pycodestyle-313** | _New_ | 2.12.1
| ~~library/python-3/pycparser-312~~ | 2.22 | _Removed_
| **library/python-3/pycparser-313** | _New_ | 2.22
| ~~library/python-3/pycurl-312~~ | 7.44.1 | _Removed_
| **library/python-3/pycurl-313** | _New_ | 7.45.6
| ~~library/python-3/pyopenssl-312~~ | 24.2.1 | _Removed_
| **library/python-3/pyopenssl-313** | _New_ | 25.0.0
| ~~library/python-3/pyrsistent-312~~ | 0.20.0 | _Removed_
| **library/python-3/pyrsistent-313** | _New_ | 0.20.0
| ~~library/python-3/pyyaml-312~~ | 6.0.2 | _Removed_
| **library/python-3/pyyaml-313** | _New_ | 6.0.2
| ~~library/python-3/rapidjson-312~~ | 1.20 | _Removed_
| **library/python-3/rapidjson-313** | _New_ | 1.20
| ~~library/python-3/semantic-version-312~~ | 2.10.0 | _Removed_
| **library/python-3/semantic-version-313** | _New_ | 2.10.0
| ~~library/python-3/setuptools-312~~ | 73.0.1 | _Removed_
| **library/python-3/setuptools-313** | _New_ | 78.1.0
| ~~library/python-3/setuptools-rust-312~~ | 1.10.1 | _Removed_
| **library/python-3/setuptools-rust-313** | _New_ | 1.11.0
| ~~library/python-3/six-312~~ | 1.16.0 | _Removed_
| **library/python-3/six-313** | _New_ | 1.17.0
| ~~library/python-3/tomli-312~~ | 2.0.1 | _Removed_
| **library/python-3/tomli-313** | _New_ | 2.2.1
| ~~library/python-3/typing-extensions-312~~ | 4.12.2 | _Removed_
| **library/python-3/typing-extensions-313** | _New_ | 4.13.0
| library/security/openssl | 3.3.2 | 3.5.0
| library/security/openssl-3 | 3.3.3 | 3.5.0
| network/dns/bind | 9.18.30 | 9.18.35
| network/openssh | 9.9.2 | 10.0.2
| network/openssh-server | 9.9.2 | 10.0.2
| network/socat | 1.8.0.1 | 1.8.0.3
| network/test/iperf | 3.17.1 | 3.18
| runtime/perl | 5.40.1 | 5.40.2
| ~~runtime/python-312~~ | 3.12.9 | _Removed_
| **runtime/python-313** | _New_ | 3.13.3
| security/sudo | 1.9.16 | 1.9.16.2
| service/network/chrony | 4.5 | 4.6.1
| service/network/smtp/dma | 0.13 | 0.14
| shell/pipe-viewer | 1.8.14 | 1.9.31
| shell/tcsh | 6.24.13 | 6.24.15
| ~~source/system/grub~~ | 0.97 | _Removed_
| system/bhyve/firmware | 20230801 | 20241101
| ~~system/boot/grub~~ | 0.97 | _Removed_
| system/cpuid | 1.8.2 | 1.8.3
| system/data/hardware-registry | 2024.3.31 | 2025.1.27
| system/data/zoneinfo | 2024.1 | 2025.2
| **system/file** | _New_ | 5.46
| system/library/dbus | 1.14.10 | 1.16.2
| system/library/libdbus | 1.14.10 | 1.16.2
| system/library/libdbus-glib | 0.112 | 0.114
| system/library/mozilla-nss | 3.105 | 3.110
| ~~system/library/python/libbe-312~~ | 0.5.11 | _Removed_
| **system/library/python/libbe-313** | _New_ | 0.5.11
| ~~system/library/python/solaris-312~~ | 0.5.11 | _Removed_
| **system/library/python/solaris-313** | _New_ | 0.5.11
| ~~system/library/python/zfs-312~~ | 0.5.11 | _Removed_
| **system/library/python/zfs-313** | _New_ | 0.5.11
| system/management/cloud-init | 23.4.1 | 24.4.1
| system/rsyslog | 8.2408.0 | 8.2502.0
| system/test/fio | 3.37 | 3.39
| **system/test/tztest** | _New_ | 0.5.11
| system/virtualization/open-vm-tools | 12.4.5 | 12.5.0
| system/watch | 3.3.16 | 4.0.5
| text/gnu-diffutils | 3.10 | 3.11
| text/gnu-gettext | 0.22.5 | 0.24
| text/less | 661 | 668
| web/curl | 8.12.0 | 8.13.0
| web/wget2 | 2.1.0 | 2.2.0
