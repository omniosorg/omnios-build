<a href="https://omnios.org">
<img src="https://omnios.org/OmniOSce_logo.svg" height="128">
</a>

# Release Notes for OmniOSce v11 r151058

## r151058ah (2026-12-21)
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

- Fixed several problems in the `ena` network driver, used on Amazon EC2. A
  device did not always recover after a reset, its LLQ configuration was not
  restored after a reset, and a late completion of a timed out admin command
  could be written to a stale buffer.

- `zoneadm attach -u` for `ipkg` and `lipkg` zones now updates the whole
  zone to match the global zone. Previously it only installed the global
  zone's version of `entire`, which failed if the zone's illumos packages were
  older, and packages outside the incorporations were not updated.

<br>

---

## r151058af (2026-12-10)
Weekly release for w/c 7th of December 2026.
> This is a non-reboot update

### Security Fixes

- `mercurial` has been updated to version 7.2.6, a
  [critical security release](https://mercurial-scm.org/security).

- `dbus` has been updated to version 1.16.6, fixing
  [vulnerabilities](https://gitlab.freedesktop.org/dbus/dbus/-/blob/dbus-1.16.6/NEWS)
  in the handling of replies to method calls.

- `xz` has been updated to version 5.8.5, fixing
  [several flaws](https://github.com/tukaani-project/xz/blob/v5.8.5/NEWS).

<br>

---

## r151058ae (2026-12-01)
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
  ([CVE-2026-136234](https://www.cve.org/CVERecord?id=CVE-2026-136234),
  [CVE-2026-136235](https://www.cve.org/CVERecord?id=CVE-2026-136235),
  [CVE-2026-136236](https://www.cve.org/CVERecord?id=CVE-2026-136236) and
  [CVE-2026-136237](https://www.cve.org/CVERecord?id=CVE-2026-136237)) - see
  [illumos 18622](https://www.illumos.org/issues/18622),
  [illumos 18634](https://www.illumos.org/issues/18634),
  [illumos 18636](https://www.illumos.org/issues/18636),
  [illumos 18640](https://www.illumos.org/issues/18640),
  [illumos 18641](https://www.illumos.org/issues/18641) and
  [illumos 18644](https://www.illumos.org/issues/18644).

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

- `OpenSSL` 3.6.5 has been patched to fix
  [multiple vulnerabilities](https://openssl-library.org/news/vulnerabilities/)
  that were addressed upstream in OpenSSL 3.5.10.

- The legacy OpenSSL 1.1.1 and 1.0.2 packages have been patched to fix
  [CVE-2026-35189](https://www.cve.org/CVERecord?id=CVE-2026-35189),
  [CVE-2026-107493](https://www.cve.org/CVERecord?id=CVE-2026-107493) and
  [CVE-2026-107496](https://www.cve.org/CVERecord?id=CVE-2026-107496).
  OpenSSL 1.1.1 has also been patched for
  [CVE-2026-84786](https://www.cve.org/CVERecord?id=CVE-2026-84786).

<br>

---

## r151058ad (2026-11-23)
Weekly release for w/c 23rd of November 2026.
> This is a non-reboot update

### Security Fixes

- `OpenJDK` packages have been updated to versions 1.8.514-01, 11.0.33.1+1,
  17.0.21.1+2 and 21.0.13.1+2, incorporating the fixes from the
  [2026/11/17](https://openjdk.org/groups/vulnerability/advisories/2026-11-17)
  OpenJDK vulnerability advisory.

- `git` has been updated to version 2.53.1, fixing
  [multiple vulnerabilities](https://github.com/git/git/blob/v2.53.1/Documentation/RelNotes/2.53.1.adoc).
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

## r151058ab (2026-11-09)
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

- `zlib` has been updated to version 1.4, fixing
  [multiple vulnerabilities](https://zlib.net/ChangeLog.txt)
  including a heap buffer overflow in `gzwrite()`
  ([CVE-2026-85091](https://www.cve.org/CVERecord?id=CVE-2026-85091)).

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

- [gpatch(1)](https://man.omnios.org/gpatch) has been updated to version
  2.8.1, fixing a flaw which could create a file outside the working directory
  when reverse-applying a patch which deletes that file
  ([CVE-2026-115207](https://www.cve.org/CVERecord?id=CVE-2026-115207)).

- `7zip` has been updated to version 26.05, which fixes
  [several bugs and vulnerabilities](https://www.7-zip.org/history.txt).

- `glib` has been updated to version 2.86.5, fixing
  [various minor security vulnerabilities](https://gitlab.gnome.org/GNOME/glib/-/blob/2.86.5/NEWS).

### Other Changes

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

## r151058y (2026-10-21)
Weekly release for w/c 19th of October 2026.
> This is a non-reboot update

### Security Fixes

- The CA certificate bundle has been updated to the one from Mozilla NSS
  3.131.1. This removes the `emSign ECC Root CA - G3`, `emSign Root CA - C1`
  and `emSign ECC Root CA - C3` root certificates following the compromise
  of intermediate certificates issued under them.

- `brotli` has been updated to version 1.2.1, addressing
  [CVE-2026-111497](https://www.cve.org/CVERecord?id=CVE-2026-111497).

## r151058w (2026-10-07)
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

- `pcre2` has been updated to version 10.49, fixing
  [multiple security issues](https://github.com/PCRE2Project/pcre2/blob/pcre2-10.49/ChangeLog)
  including an out-of-bounds write when using a growable JIT stack
  ([CVE-2026-103111](https://www.cve.org/CVERecord?id=CVE-2026-103111)).

- [iperf3(1)](https://man.omnios.org/iperf3) has been updated to version
  3.22, fixing
  [multiple vulnerabilities](https://github.com/esnet/iperf/blob/3.22/RELNOTES.md)
  including a remote use-after-free in the server and a heap buffer
  overflow in authentication
  ([CVE-2026-101283](https://www.cve.org/CVERecord?id=CVE-2026-101283) and
  [CVE-2026-101276](https://www.cve.org/CVERecord?id=CVE-2026-101276)).

- `Python` has been updated to version 3.13.16, fixing
  [multiple security issues](https://docs.python.org/release/3.13.16/whatsnew/changelog.html)
  including a flaw in the `tarfile` extraction filters which could allow a
  crafted archive to modify files outside the destination directory
  ([CVE-2026-82049](https://www.cve.org/CVERecord?id=CVE-2026-82049)).

- [groff(1)](https://man.omnios.org/man1/groff) has been updated to version
  1.24.2, fixing command injection vulnerabilities in `mmroff`, `pdfmom`
  and `pre-grohtml` which could allow malicious input to escape the
  formatter's safer mode.

### Other Changes

- The time zone database has been updated to version 2026e.

- C++ programs built with the `gcc` 14 or 15 compiler could crash when a
  `std::locale` object was destroyed, because the `std::ctype<char>` facet
  did not initialise its locale pointer.

<br>

---

## r151058v (2026-10-02)
Weekly release for w/c 28th of September 2026.
> This is a non-reboot update

### Security Fixes

- `expat` has been updated to version 2.8.5, fixing a UTF-16 decoding flaw in
  the XML parser which could allow malformed input to reach the application
  ([CVE-2026-93990](https://www.cve.org/CVERecord?id=CVE-2026-93990)).

- `OpenSSL` has been updated to version 3.6.5, fixing
  [multiple vulnerabilities](https://openssl-library.org/news/vulnerabilities/)
  including a heap memory disclosure in DTLS handshake retransmission
  ([CVE-2026-84782](https://www.cve.org/CVERecord?id=CVE-2026-84782)).

<br>

---

## r151058u (2026-09-24)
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

## r151058t (2026-09-18)
Weekly release for w/c 14th of September 2026.
> This is a non-reboot update

### Security Fixes

- [vim(1)](https://man.omnios.org/vim) has been updated to version 9.2.1014,
  fixing
  [multiple security issues](https://github.com/vim/vim/security/advisories).

- `xz` has been updated to version 5.8.4, fixing an invalid memory access in
  the decoder following a failed memory allocation
  ([GHSA-5qpq-xqfv-j9pg](https://github.com/tukaani-project/xz/security/advisories/GHSA-5qpq-xqfv-j9pg)).

### Other Changes

- The time zone database has been updated to version 2026d.

- `libxml2` is now built with `-D_REENTRANT` so that it uses the per-thread
  `errno`. Without this, error codes could be mixed up between threads in a
  multi-threaded program.

<br>

---

## r151058s (2026-09-10)
Weekly release for w/c 7th of September 2026.
> This update requires a reboot

### Security Fixes

- [curl(1)](https://man.omnios.org/curl) has been updated to version 8.22.0,
  fixing [multiple security issues](https://curl.se/docs/vuln-8.21.0.html).

- `libxml2` has been updated to version 2.15.4, fixing
  [multiple security issues](https://gitlab.gnome.org/GNOME/libxml2/-/releases/v2.15.4)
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

### Other Changes

- C++ shared libraries built with the `gcc` 15 compiler could incorrectly
  determine that the process was single-threaded, causing `std::call_once`
  to fail with an `Unknown error` exception and `std::mutex` locks to have
  no effect. Affected software must be rebuilt with the updated compiler to
  pick up the fix.

<br>

---

## r151058q (2026-08-25)
Weekly release for w/c 24th of August 2026.
> This update requires a reboot

### Security Fixes

- `OpenSSL` has been updated to version 3.6.4, fixing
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

- `OpenJDK` 21 incorrectly determined that the system did not support IPv6,
  causing Java applications to run in IPv4-only mode.

- The loadable builtin modules for [bash(1)](https://man.omnios.org/bash)
  were missing from the package due to a silent build failure, and the
  default search path for loadable builtins did not include the directory
  to which they are delivered. The modules are now shipped once again.

<br>

---

## r151058j (2026-07-08)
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

<br>

---

## r151058f (2026-06-12)
Weekly release for w/c 8th of June 2026.
> This update requires a reboot

### Security Fixes

* OpenSSL Has been updated to version 3.6.3, fixing multiple vulnerabilities.

* Updated Intel CPU microcode to 20260512

* 7zip updated to version 26.01

### Other Changes

* Bhyve leaked some CPU leafs on AMD that could cause some recent Linux
  guests to panic on a divide-by-zero.

<br>

---

## r151058c (2026-05-22)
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

Stable Release, 4th of May 2026

`uname -a` shows `omnios-r151058-516f7694c9`

r151058 release repository: https://pkg.omnios.org/r151058/core

## Upgrade Notes

Upgrades are supported from the r151054 and r151056 releases only. If
upgrading from an earlier version, upgrade in stages, referring to the table
at <https://omnios.org/upgrade>.

## New features since r151056

### System Features

* IPv6 networking has gained a fast path implementation, similar to that
  already present for IPv4. This bypasses the data link services (DLS) layer
  for suitable traffic and improves throughput.

* The kernel MAC framework's softring polling code now correctly enforces its
  configured byte limit, and various accounting issues with fanout statistics
  and dual-stack TCP softrings have been corrected.

* Disabling hardware checksum offload via `dohwcksum` now also disables Large
  Segment Offload (LSO), preventing transmission failures on certain
  interfaces.

* The Intel IOMMU code is now more informative when it encounters unknown
  remapping structures, and the `immu-dmar-print` debug option works again.

### Commands and Command Options

* The [snoop(8)](https://man.omnios.org/snoop) utility has gained a new
  direction flag, along with corresponding incoming- and outgoing-only DLPI
  capture modes in the kernel. This makes it possible to reliably capture
  only inbound or only outbound traffic on an interface.

* [smbios(8)](https://man.omnios.org/smbios) now displays an
  endian-corrected form of the system UUID alongside the raw value, decodes
  Type 43 (TPM) records and decodes management device and component records.

* `pcieadm` has gained the ability to decode Data Object Exchange (DOE)
  capabilities, decode Virtio vendor-specific capabilities, display PCI
  configuration space at arbitrary offsets and manipulate device BARs.

* [nvmeadm(8)](https://man.omnios.org/nvmeadm) can now run vendor-specific
  commands, list namespace format information and supports several Sandisk
  vendor-specific commands and log pages, including telemetry log retrieval.
  The identify controller and features support has been updated for the
  NVMe 2.1 specification.

* [diskinfo(8)](https://man.omnios.org/diskinfo) now correctly displays
  location information for NVMe devices.

* [du(1)](https://man.omnios.org/du) handles large offsets correctly and
  the `-A` flag continues to report block counts rather than bytes.

* [pmap(1)](https://man.omnios.org/pmap) now supports the `-A` option when
  inspecting core files.

* [cp(1)](https://man.omnios.org/cp) and [mv(1)](https://man.omnios.org/mv)
  have gained a new `-n` option (do not overwrite an existing file), and
  [ln(1)](https://man.omnios.org/ln) has gained `-i` (interactive prompt
  before overwrite). The `-i` mode now also prompts before overwriting
  non-regular files.

### Libraries and Library Functions

* AES-GMAC sign and verify support has been added to PKCS#11, and the
  underlying kernel AES implementation now supports GMAC input through the
  standard mac interfaces.

* `atan2(0.0, -0.0)` no longer sets `errno` unexpectedly.

### Networking

* SMB 3.1.1 supports GMAC signing, with associated capability negotiation.
  This generally offers better performance than CMAC on modern hardware.
  The supporting cryptographic infrastructure has been reworked to use
  unified MAC functions and single-shot scatter/gather signing interfaces.

* SMB Active Directory join has been improved: the server now avoids using
  kadmin/setpw kpasswd when not required, falls back gracefully if
  `krb5.conf` is not configured and recovers cleanly from a domain re-join
  failure that previously left `smbd` in an inconsistent state.

* SMB2 asynchronous responses now more closely match the behaviour of
  Windows servers.

* The C$ administrative share now requires administrative privileges.

* Multiple fixes to the kernel NLM (Network Lock Manager) implementation
  resolve memory leaks, NULL pointer dereferences, port leaks that could
  cause NFS services to become unavailable, and a regression with macOS 14
  servers.

### ZFS

* `zfs change-key` can now atomically update user properties at the same
  time as it changes an encryption key, by way of new `-o user:prop=value`
  arguments. This eliminates a window in which the property and key could
  become out of sync.

* A bug in the ZFS Intent Log replay path could cause transactions to be
  replayed out of order following an unexpected system restart, potentially
  leading to data corruption. This has been fixed.

* The SMB server and ZFS getattr paths now avoid many redundant idmap
  lookups, improving performance for SMB workloads on ZFS.

### Bhyve

* Bhyve now supports transitional virtio devices, presenting both the
  legacy and modern (1.0+) virtio interfaces simultaneously. This improves
  guest compatibility, particularly for guests booted via modern UEFI
  firmware.

* The viona virtual NIC has gained virtio-net multi-queue support, and now
  supports asymmetric receive and transmit queue sizes. Bhyve advertises
  link speed and duplex to guests, and the corresponding illumos `vioif`
  driver consumes that information.

* The bhyve virtio-scsi device is now enabled, supports multiple backends,
  multiple targets and task management functions, and offers a USCSI
  backend.

* The kernel `vioscsi` driver has received numerous correctness fixes.

* Virtio devices in bhyve no longer expose unsupported MSI capabilities;
  only legacy and MSI-X interrupts are advertised.

* Various smaller bhyve improvements: better diagnostics for non-bootable
  VMs, the umouse device makes fewer assumptions about the request format,
  and the pci-uart device sets the correct subclass.

* Setting the `bootnext` attribute in a bhyve-branded zone no longer
  prevents the zone from booting.

### LX zones

* The emulated `/proc/self/coredump_filter` file is now provided.

### Hardware Support

* A new I2C and SMBus framework has been added to illumos, providing the
  `i2cnex` kernel driver, `libi2c.so.1` userland library and the
  [i2cadm(8)](https://man.omnios.org/i2cadm) administration tool.

* A new kernel GPIO framework provides the `kgpio`
  driver, `libxpio.so.1` library and the
  [gpioadm(8)](https://man.omnios.org/gpioadm) command, along with support
  for AMD GPIO controller attributes.

* New drivers built on these two frameworks include:
  * Intel SMBus Controllers (`pchsmbus(4D)` and `ismt(4D)`)
  * LTC4305/6 I2C Mux and GPIO
  * PCA954x family I2C multiplexers
  * PCA953x family I2C GPIO expanders
  * AT24C family I2C EEPROMs
  * DDR4 and DDR5 I2C SPD EEPROMs
  * TS511x DDR5 temperature sensors (integrated with ksensor)
  * LM75 family I2C temperature sensors
  * TMP43x family I2C temperature sensors

* A new EEPROM driver framework provides a standardised character device
  interface for EEPROM-class devices.

* Support has been added for the Intel E610 family of network interfaces
  via the `ixgbe` driver.

* The `ena` driver now attaches correctly on AWS Nitro v5/v6 instance
  types (such as the `m8a` family).

* The libsff values have been updated to reflect the latest SFF
  transceiver specifications.

* Support has been added for AMD Phoenix 2 processors in `amdzen(4D)`,
  and for Alder Lake-N SMBus device IDs.

* On Zen5 processors with sufficiently new microcode, the previously
  disabled `RDSEED` instruction is now re-enabled.

* The `asy(4D)` serial driver has gained better debugging facilities and
  is no longer overly chatty when ports are missing.

### Storage

* `scsi_vhci` now supports configuration of the load-balancing policy for
  individual logical units via [mpathadm(8)](https://man.omnios.org/mpathadm),
  rather than only globally.

* NVMe devices used as a system boot device no longer end up with only a
  single I/O queue, and are no longer reported as failed by ZFS when they
  return a queue-saturation error.

### Modular Debugger

* `mdb` has gained a new dcmd (`::pcie_fatal_errors`) for inspecting the
  source of a PCIe fatal error, to aid in diagnosing AER-reported failures.

### Boot Loader

* On UEFI, the loader now produces stack traces on panics and faults,
  no longer complains about missing block device handles, and several
  bugs in UEFI and the TSS setup have been resolved.

* IP fragment reassembly in the loader has been corrected.

* Systems which map the linear framebuffer above 32 bits no longer cause
  `dboot` to overwrite arbitrary memory because the BSS is now correctly
  zeroed.

### Cryptography

* New tests have been added for HMAC-SHA2 and various PKCS CCM/GCM cases.
  In the process, a panic in the kernel crypto driver and a
  `cryptoadm` failure to retrieve the mechanism list were fixed.
  Crypto tests can also now be run as a non-root user.

### Installer

* It was previously not possible to configure the serial console
  configuration during installation for anything other than `ttya`; this
  has been corrected.

### Developer Features

* OmniOS userland is now built with gcc 15 by default. The previous
  gcc 14 compiler remains available, and a new `developer/gcc15` package
  has been added. A large number of packages have received minor build
  fixes for compatibility with the newer compiler.

* The kernel runtime linker is now able to load larger kernel modules.

* The `cw` compiler wrapper has gained a `--time` option to report
  compiler execution time.

* `pcre2` is now built with JIT support.

### Deprecated features

* The `grub` boot loader is deprecated and was removed in the r151048
  release. If you have not yet migrated to the new boot loader, and would like
  assistance, please
  [get in touch](https://omnios.org/about/contact).

* OpenSSL 1.0.x and 1.1.1 are deprecated and reached end-of-support at the end
  of 2019 and in September 2023 respectively. OmniOS has transitioned to
  OpenSSL 3 and still ships older versions for backwards compatibility, but
  these are maintained solely on a best-efforts basis. If possible, recompile
  software to use OpenSSL 3.

* Python 2 is now end-of-life and will not receive any further updates. The
  `python-27` package is still available for backwards compatibility but will
  be maintained only on a best-efforts basis.

* OpenSSH in OmniOS no longer provides support for GSSAPI key exchange.
  This was removed in release r151038.

### Package changes

| Package | Old Version | New Version |
| :------ | :---------- | :---------- |
| compress/7zip | 25.1 | 26.0
| compress/brotli | 1.1.0 | 1.2.0
| compress/lzip | 1.25 | 1.26
| compress/xz | 5.8.1 | 5.8.3
| data/iso-codes | 4.18.0 | 4.20.1
| database/sqlite-3 | 3.50.4 | 3.51.3
| **developer/gcc15** | _New_ | 15.2.0
| developer/gnu-binutils | 2.45 | 2.46.0
| developer/macro/gnu-m4 | 1.4.20 | 1.4.21
| developer/swig | 4.3.1 | 4.4.1
| developer/versioning/git | 2.51.2 | 2.53.0
| developer/versioning/mercurial | 7.0.2 | 7.2
| editor/vim | 9.1.1730 | 9.2.68
| file/gnu-coreutils | 9.8 | 9.10
| library/expat | 2.7.2 | 2.7.5
| library/glib2 | 2.84.4 | 2.86.4
| library/libmagic | 5.46 | 5.47
| library/libxml2 | 2.14.6 | 2.15.2
| library/libxslt | 1.1.43 | 1.1.45
| library/lzlib | 1.15 | 1.16
| library/ncurses | 6.5.20240511 | 6.6
| library/nghttp2 | 1.67.1 | 1.68.1
| library/nspr | 4.37 | 4.38.2
| library/pcre2 | 10.46 | 10.47
| library/python-3/attrs-313 | 25.3.0 | 25.4.0
| library/python-3/coverage-313 | 7.10.6 | 7.13.5
| library/python-3/crossenv-313 | 1.5.0 | 1.6.1
| library/python-3/cryptography-313 | 45.0.7 | 46.0.5
| library/python-3/idna-313 | 3.10 | 3.11
| library/python-3/jsonrpclib-313 | 0.4.3.4 | 1.0.0
| library/python-3/meson-313 | 1.9.0 | 1.10.2
| library/python-3/orjson-313 | 3.11.3 | 3.11.7
| library/python-3/packaging-313 | 25.0 | 26.0
| library/python-3/pip-313 | 25.2 | 26.0.1
| library/python-3/pycparser-313 | 2.22 | 3.0
| library/python-3/pycurl-313 | 7.45.6 | 7.45.7
| library/python-3/pyopenssl-313 | 25.1.0 | 26.0.0
| library/python-3/pyyaml-313 | 6.0.2 | 6.0.3
| library/python-3/setuptools-313 | 80.9.0 | 82.0.1
| library/python-3/tomli-313 | 2.2.1 | 2.4.0
| library/security/openssl | 3.5.6 | 3.6.2
| library/security/openssl-3 | 3.5.6 | 3.6.2
| library/unixodbc | 2.3.12 | 2.3.14
| library/zlib | 1.3.1 | 1.3.2
| network/dns/bind | 9.18.39 | 9.18.47
| network/openssh | 10.0.2 | 10.3.1
| network/openssh-server | 10.0.2 | 10.3.1
| network/socat | 1.8.0.3 | 1.8.1.1
| network/test/iperf | 3.19.1 | 3.20
| runtime/python-313 | 3.13.9 | 3.13.12
| shell/bash | 5.3 | 5.3.3
| shell/pipe-viewer | 1.9.34 | 1.10.5
| system/file | 5.46 | 5.47
| **system/gpio** | _New_ | 0.5.11
| **system/i2c** | _New_ | 0.5.11
| system/library/g++-runtime | 14 | 15
| system/library/gcc-runtime | 14 | 15
| system/library/gfortran-runtime | 14 | 15
| system/library/gobjc-runtime | 14 | 15
| system/library/mozilla-nss | 3.116 | 3.122
| system/library/pcap | 1.10.5 | 1.10.6
| system/management/snmp/net-snmp | 5.9.4 | 5.9.5.2
| system/rsyslog | 8.2508.0 | 8.2602.0
| **system/test/i2ctest** | _New_ | 0.5.11
| system/virtualization/open-vm-tools | 13.0.0 | 13.0.10
| system/watch | 4.0.5 | 4.0.6
| terminal/tmux | 3.5 | 3.6
| text/groff | 1.23.0 | 1.24.1
| text/less | 679 | 692
| text/words | 20200724 | 20260225
| web/wget2 | 2.2.0 | 2.2.1
