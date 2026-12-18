<a href="https://omnios.org">
<img src="https://omnios.org/OmniOSce_logo.svg" height="128">
</a>

# Release Notes for OmniOSce v11 r151060

## r151060h (2026-12-21)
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

## r151060f (2026-12-10)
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

- `libffi` has been updated to version 3.8.3, fixing
  [multiple security issues](https://github.com/libffi/libffi/releases/tag/v3.8.3).

- The `XML::Parser` perl module has been updated to version 2.61, fixing
  [several flaws](https://github.com/cpan-authors/XML-Parser/blob/main/Changes)
  in the handling of encoding maps.

### Other Changes

- `open-vm-tools` has been updated to version 13.1.10; see the
  [upstream release notes](https://github.com/vmware/open-vm-tools/blob/stable-13.1.10/ReleaseNotes.md).
  The vulnerabilities fixed in this release are in the VGAuth service, which
  is not part of the OmniOS package.

<br>

---

## r151060e (2026-12-01)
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
  ([CVE-2026-136233](https://www.cve.org/CVERecord?id=CVE-2026-136233)),
  corrupt host kernel memory through a crafted TCP segmentation offload
  request
  ([CVE-2026-113871](https://www.cve.org/CVERecord?id=CVE-2026-113871)), have
  host kernel memory used as virtqueue descriptor data
  ([CVE-2026-136232](https://www.cve.org/CVERecord?id=CVE-2026-136232)), or
  read and write memory of the `bhyve` process outside the guest
  ([CVE-2026-136234](https://www.cve.org/CVERecord?id=CVE-2026-136234),
  [CVE-2026-136235](https://www.cve.org/CVERecord?id=CVE-2026-136235),
  [CVE-2026-136236](https://www.cve.org/CVERecord?id=CVE-2026-136236) and
  [CVE-2026-136237](https://www.cve.org/CVERecord?id=CVE-2026-136237)) - see
  [illumos 18608](https://www.illumos.org/issues/18608),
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

- `libffi` has been updated to version 3.8.2, fixing
  [multiple security issues](https://github.com/libffi/libffi/security/advisories).

- [screen(1)](https://man.omnios.org/screen) has been updated to version
  5.0.3, fixing a use after free when a window is freed, an off-by-one error
  in resize handling and a missing socket path length check.

- The YAML library bundled with `rsyslog` has been updated to version 0.2.7,
  which limits the nesting depth of collections
  ([CVE-2026-44842](https://www.cve.org/CVERecord?id=CVE-2026-44842)).

- `OpenSSL` 3.6.5 has been patched to fix
  [multiple vulnerabilities](https://openssl-library.org/news/vulnerabilities/)
  that were addressed upstream in OpenSSL 3.5.10.

- The legacy OpenSSL 1.1.1 and 1.0.2 packages have been patched to fix
  [CVE-2026-35189](https://www.cve.org/CVERecord?id=CVE-2026-35189),
  [CVE-2026-107493](https://www.cve.org/CVERecord?id=CVE-2026-107493) and
  [CVE-2026-107496](https://www.cve.org/CVERecord?id=CVE-2026-107496).
  OpenSSL 1.1.1 has also been patched for
  [CVE-2026-84786](https://www.cve.org/CVERecord?id=CVE-2026-84786).

### Other Changes

- bhyve could miscalculate the length of an I/O vector when splitting it -
  see [illumos 18535](https://www.illumos.org/issues/18535).

- `rsyslog` file actions configured using the legacy selector syntax failed to
  write to a target that is a symbolic link, such as `/dev/sysmsg`, or
  `/dev/null` in the global zone.

- `libpcap` has been updated to version 1.11.1, fixing several bugs in packet
  filter compilation.

<br>

---

## r151060d (2026-11-23)
Weekly release for w/c 23rd of November 2026.
> This is a non-reboot update

### Security Fixes

- `OpenJDK` packages have been updated to versions 1.8.514-01, 11.0.33.1+1,
  17.0.21.1+2 and 21.0.13.1+2, incorporating the fixes from the
  [2026/11/17](https://openjdk.org/groups/vulnerability/advisories/2026-11-17)
  OpenJDK vulnerability advisory.

- `git` has been updated to version 2.56.1, fixing
  [multiple vulnerabilities](https://github.com/git/git/blob/v2.56.1/Documentation/RelNotes/2.56.1.adoc).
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

## r151060b (2026-11-09)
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
  ([CVE-2026-102484](https://www.cve.org/CVERecord?id=CVE-2026-102484) and
  [CVE-2026-102485](https://www.cve.org/CVERecord?id=CVE-2026-102485)).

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

- `glib` has been updated to version 2.88.4, which includes
  [a number of security fixes](https://gitlab.gnome.org/GNOME/glib/-/blob/2.88.4/NEWS)
  covering areas such as Unicode normalisation, logging and D-Bus
  authentication.

### Other Changes

- Fixed two bugs in the 9P file sharing support in bhyve. Guests using the
  9P2000 or 9P2000.u protocols were told that symbolic links were plain files,
  and non-root users in a guest were denied access to any file with a
  non-trivial ACL.

- `lz4` has been updated to version 1.11.0, fixing data corruption in ring
  buffer decoding and in rare cases of streaming compression. See the
  [upstream release notes](https://github.com/lz4/lz4/releases/tag/v1.11.0)
  for the full list of changes.

- OpenSSH has been updated to version 10.6p2, which fixes a CPU spin when
  `ChannelTimeout` is in use and allows `ssh-mldsa44-ed25519` as a CA signature
  algorithm. The security issue addressed by this release affects certain
  Linux systems and does not affect OmniOS. See the
  [upstream release notes](https://www.openssh.org/txt/release-10.6p2)
  for details.

<br>

---

Stable Release, 2nd of November 2026

`uname -a` shows `omnios-r151060-513bc64de92`

r151060 release repository: https://pkg.omnios.org/r151060/core

## Upgrade Notes

Upgrades are supported from the r151054, r151056 and r151058 releases
only. If upgrading from an earlier version, upgrade in stages, referring to the
table at <https://omnios.org/upgrade>.

This release introduces a new format for IPS package images which
brings significant performance improvements - see
[Package Management](#package-management) below. Existing images are not
upgraded automatically since, once upgraded, an image can no longer be
managed by older versions of the packaging software. Booting back into an
earlier boot environment is not affected, but it is then not possible to mount
and modify the upgraded boot environment from there. Once the system has been
upgraded, and once you are satisfied that you will not need to manage the
image with an older version of `pkg`, run `pkg update-format` to upgrade the
image format and benefit fully from the improvements. If you have non-global
zones, you can update them all at the same time with `pkg update-format -r`
and the usual `-z` and `-Z` options are supported if you wish to limit the
scope.

OpenSSH has been updated to version 10.6p1, which brings a number of changes
in behaviour that may affect existing configurations and scripts - see
[System Features](#system-features) below.

## New features since r151058

### Package Management

* The IPS packaging system has received significant performance improvements.
  Amongst the highlights are:

  * installing or removing a single small package takes around 35% of the
    time it previously did;
  * memory usage is dramatically reduced - `pkg list -a` on a large
    package repository uses around a tenth of the memory it did before, and
    planning a large update around 40% less;
  * the local search index is updated incrementally as packages change,
    instead of periodically requiring a slow full rebuild;
  * all `pkg` invocations start faster.

* The package dependency solver is faster, particularly on images with
  large package catalogues. When an operation cannot be satisfied, it now
  also produces a concise summary of the root cause instead of many pages
  of cascading rejections; the full detail remains available via the `-v`
  option.

* These improvements come with a new image format, version 5. Newly created
  images, including newly installed systems and newly created zones, use
  the new format automatically. Existing images continue to work, but must
  be explicitly upgraded to the new format in order to see the full benefit.
  This is not done automatically since, once upgraded, an image can no
  longer be managed by older versions of the packaging software. Run
  [pkg update-format](https://man.omnios.org/man1/pkg) to upgrade the global
  zone image, or `pkg update-format -r` to upgrade any installed non-global
  zones at the same time. `pkg` displays a reminder after operations on an
  image which is still in the old format.

* `pkg` no longer incorrectly reports a partial failure when the currently
  selected implementation of a mediated link (such as `/usr/bin/python`) is
  removed while another installed implementation satisfies the link.

* `pkg update -n` now returns the correct exit code when a dry run finds
  that there is insufficient disk space in a non-global zone, and
  insufficient space during a dry run is reported as a message instead of
  an error.

### System Features

* The NFS server now supports delegations when serving NFSv4.1, including
  the session back-channel used to recall them. This improves client caching
  behaviour and performance for NFSv4.1 mounts.

* The SMB client now supports SMB protocol version 3.1.1, and a number of
  problems with the [smbfs(4FS)](https://man.omnios.org/smbfs) client have
  been fixed, including a rename failure with some SMB2 servers.

* SMF service methods can now exit with the new `SMF_EXIT_TEMP_DISABLE` code
  to request that the service be temporarily disabled until the next system
  boot; see [smf_method(7)](https://man.omnios.org/smf_method).

* All userland packages are now built so that programs and libraries use the
  thread-safe, per-thread `errno` and `h_errno` variables instead of the
  historical global variables, which could return stale values when used
  from any thread other than the first.

* Address space layout randomisation (ASLR) is now enabled by default for
  all processes in new installations, and in non-global zones created on a
  system where it is enabled. Existing installations are not changed on
  upgrade; to enable it on an existing system, or in an existing zone, run
  the following commands and then reboot the system or zone:

      # svccfg -s svc:/system/process-security setprop default/aslr = true
      # svcadm enable svc:/system/process-security

  See [security-flags(7)](https://man.omnios.org/security-flags) for
  details of this and the other available process security flags, and
  [psecflags(1)](https://man.omnios.org/psecflags) for managing them on a
  per-process basis.

* All 32-bit programs and libraries are now linked with a non-executable
  data segment, so that 32-bit processes no longer run with an executable
  heap, bringing them into line with 64-bit processes.

* The `/dev` symbolic link database is now integrity-checked when loaded,
  and duplicate entries no longer accumulate in it indefinitely, fixing a
  source of slow boot-time device enumeration on long-lived systems.

* Initial system clock (TSC) calibration is more accurate on systems where
  the HPET is used as the reference timer, and processors which report the
  TSC frequency via the CPUID instruction now have that value used directly.
  Both improve timekeeping precision from boot.

* The `cpu_info` kstat now includes the APIC ID of each processor.

* [strftime(3C)](https://man.omnios.org/strftime) no longer returns stale
  timezone abbreviations after the timezone is changed, and can no longer
  access freed memory when another thread calls `tzset()` at the same time.

* The `pfexecd` daemon now limits the size of the door thread pool.

* A panic in the kernel terminal emulator caused by console messages sent
  while the console keyboard or display was being reconfigured has been
  fixed.

* A panic in the NFS server, triggered when a file locked by an NFS client
  was then opened and written to by a local process, has been fixed.

* The BIND DNS client utilities, such as [dig(1)](https://man.omnios.org/dig)
  and [host(1)](https://man.omnios.org/host), and their supporting libraries
  have been updated from the 9.18 branch to 9.20. See the upstream
  [release notes](https://bind9.readthedocs.io/en/v9.20.29/notes.html) for
  details of the changes between these versions.

* `cloud-init` has been updated from version 24.4.1 to 26.2. Alongside the
  upstream changes, several bug fixes mean that instances boot more quickly,
  the console login prompt appears earlier in the boot process, and the SSH
  service is now started only after the host keys have been regenerated.

* OpenSSH has been updated to version 10.6p1. See the upstream
  [release notes](https://www.openssh.com/releasenotes.html) for full
  details. Users should be aware of the following changes in behaviour:
  * [sshd(8)](https://man.omnios.org/sshd) now logs a message when a client
    uses a key exchange method which is not post-quantum safe. This is
    controlled by the new `WarnWeakCrypto` option in
    [sshd_config(5)](https://man.omnios.org/sshd_config), which is enabled
    by default;
  * compression is less effective, as part of the compression algorithm
    has been disabled to close a side channel between channels which share
    a connection;
  * [ssh(1)](https://man.omnios.org/ssh) no longer accepts user names containing
    `$` or `\` when they are given on the command line. User names set
    with the `User` directive in a configuration file are not affected;
  * a peer which sends anything other than key exchange messages during a
    key re-exchange is now disconnected, which may affect some third-party
    SSH implementations;
  * the `-R` option to [scp(1)](https://man.omnios.org/scp) is deprecated
    and now produces a warning;
  * `sshd -G` now prints directive names in mixed case, which may affect
    scripts that parse the output;
  * setting `GSSAPIDelegateCredentials no` in `sshd_config` now takes
    effect. It was previously ignored on OmniOS.

### Commands and Command Options

* The [cp(1)](https://man.omnios.org/cp), [mv(1)](https://man.omnios.org/mv)
  and [ln(1)](https://man.omnios.org/ln) utilities now accept a `-T` option
  to treat the target as a file instead of a directory, and `ln` now also
  supports the POSIX `-L` and `-P` options to control whether a symbolic
  link source is followed.

* The [rm(1)](https://man.omnios.org/rm) utility now supports `-d` to remove
  empty directories and `-v` to report each removal as it happens.

* The [pwd(1)](https://man.omnios.org/pwd) utility now supports the POSIX
  `-L` and `-P` options for reporting the logical or physical working
  directory.

* The [du(1)](https://man.omnios.org/du) utility now has a `-A` option to
  show the apparent size of files instead of the disk blocks they occupy,
  and a `-b` option to report sizes in bytes. These are useful on
  filesystems which employ compression, or in the presence of sparse files.

* The [ps(1)](https://man.omnios.org/ps) utility has a new `-m` option
  which reports per-process (or, together with `-L`, per-thread) microstate
  accounting information - time spent in user mode, system mode, page
  faults, lock waits and so on - along with corresponding new `-o` output
  fields.

* When capturing to a file, [snoop(8)](https://man.omnios.org/snoop) now
  reports the number of packets lost during the capture.

* The `pcieadm` utility now shows device location information in
  `show-devs` output. The old private `pcieb` tool has
  been merged into it, adding subcommands for retraining PCIe links and
  managing their speed.

* Several utilities - [find(1)](https://man.omnios.org/find),
  [xargs(1)](https://man.omnios.org/xargs) and
  [make(1S)](https://man.omnios.org/make) - now use `posix_spawn()` to
  launch commands, making them faster, particularly when run from a large
  process.

* GNU [screen(1)](https://man.omnios.org/screen) has been updated to
  version 5.0.2, a major new upstream release.

### Libraries and Library Functions

* The [posix_spawn(3C)](https://man.omnios.org/posix_spawn) family is
  now implemented in the kernel and is significantly faster. It no longer needs
  to suspend the parent's threads or copy the parent's address space metadata
  when starting a new process.

* libc now provides the C23 `char8_t` conversion functions
  [mbrtoc8(3C)](https://man.omnios.org/mbrtoc8) and
  [c8rtomb(3C)](https://man.omnios.org/c8rtomb), along with `_l` locale
  variants of the full `uchar.h` family. The `char16_t` and `char32_t`
  functions now always operate on Unicode, as the standard requires.

* The [libscf(3LIB)](https://man.omnios.org/libscf) library now provides new
  administrative functions which operate directly on an `scf_instance_t`
  handle, such as `smf_enable_instance_by_instance()`, together with
  `smf_refresh_all_instances()` and `smf_get_state_by_instance()`.

* [getifaddrs(3SOCKET)](https://man.omnios.org/getifaddrs) now returns
  properly formed `AF_LINK` entries, with the interface type and name filled
  in to the `sockaddr_dl` structure, improving compatibility with software
  ported from other platforms.

* Assorted libc correctness fixes: `duplocale()` correctly copies the locale
  name; exiting threads no longer free their per-thread locale out from
  under `uselocale()` consumers; and `getmntent()` no longer falls back to
  parsing `/etc/mnttab` as plain text after a transient error.

* [aio_cancel(3C)](https://man.omnios.org/aio_cancel) no longer leaks
  asynchronous I/O worker threads. Previously each cancellation left a
  worker unable to handle further cancellations, and once all of the
  workers were in that state subsequent asynchronous I/O requests failed.

### Networking

* IPv4 addresses in RFC 1918 private ranges are no longer treated as
  site-local for the purposes of RFC 6724 destination address selection,
  fixing cases where IPv6 destinations were incorrectly de-prioritised on
  dual-stack systems using private IPv4 addressing.

* Several long-standing problems with datalink bandwidth limits (`maxbw`)
  have been fixed. Setting or removing a limit can no longer block or freeze
  transmission on a link, and low configured bandwidths no longer risk
  stopping traffic entirely.

* A panic when re-adding a previously removed interface to a link
  aggregation has been fixed.

* The `cxgbe` driver for Chelsio Terminator network interfaces now supports
  multiple MAC rings and more receive and transmit queues, improving
  throughput on these adapters.

* The `vioif` virtio network driver now supports multiple queue pairs,
  allowing network traffic in virtual machines to scale across multiple
  vCPUs. It also now programs the device's unicast and multicast address
  filters instead of relying on the device delivering all traffic, so
  adding further MAC addresses to a vioif interface, for example by creating
  a VNIC on top of it, no longer forces the device into promiscuous mode
  with software classification. A number of smaller vioif and virtio
  framework bugs have been fixed at the same time.

* A hang in the `i40e` driver, where a transmit ring could freeze
  when passed an invalid MSS value, has been fixed.

* The virtio framework now supports the event index feature, which reduces
  both the interrupt rate and the number of device notifications (each of
  which is a VM exit) for virtio devices under load. The feature is
  negotiated by the framework, so all virtio client drivers benefit. Queues
  can also now share an MSI-X interrupt vector, so the number of queue pairs
  which `vioif` can enable is no longer limited by the number of vectors
  available to the driver.

* The DHCP client now understands the "Classless Static Route" option
  (RFC 3442), which is used by some cloud providers, such as Oxide, Hetzner
  and Google Compute Engine, to describe off-subnet gateways.

* Socket options for `IPPROTO_IP` and `IPPROTO_IPV6` can now be set and
  retrieved on TCP connections which were accepted from IPv4 peers by a
  dual-stack IPv6 listener.

### ZFS

* The new `zpool wait` command blocks until background pool activity -
  scrub, resilver, device replacement, initialisation, checkpoint discard or
  asynchronous freeing - has completed, and can also display the progress of
  such activity at intervals. In support of this, `zpool scrub`,
  `zpool replace`, `zpool attach`, `zpool initialize` and
  `zpool checkpoint --discard` now take a `-w` flag to wait for the
  operation to finish. See [zpool(8)](https://man.omnios.org/zpool).

* Raising or removing a ZFS quota is now always permitted, even when the
  dataset is over the current quota.

* A number of stability fixes have been incorporated. A panic which could occur
  when decompressing gzip-compressed data under low memory conditions, a panic
  when running `zpool split` on certain pool layouts, and an unhelpful error
  when creating a pool on a plain file when the file size is not a multiple of
  the sector size have all been fixed.

### Bhyve

* The `viona` para-virtualised network device now offers IPv6 TSO offload to
  guests, improving IPv6 transmit performance, and no longer interrupts the
  guest when none of the received packets could be delivered.

* `viona` also now supports the virtio event index feature, which lets guest
  drivers suppress transmit completion interrupts far more effectively, and
  improves throughput. It can also now install the guest's multicast MAC filter
  table and primary MAC address in the kernel instead of delivering all
  multicast frames on the link regardless of the guest's subscriptions. illumos
  guests benefit from both automatically through the `vioif` driver changes
  described under Networking.

* VNC now works in the common case for bhyve guests which boot with the
  legacy CSM firmware and have `vga=on` set.

* The bhyve virtio-console device now defers port-name announcements until
  the guest signals that it is ready, fixing lost console names with some
  guests.

* bhyve now produces diagnostic messages when guest drivers misbehave,
  making guest problems easier to debug, and the virtio-scsi and XHCI (USB)
  device models have been updated with fixes from FreeBSD.

* Several important stability fixes have been made to the bhyve kernel
  module, including in the areas of nested page table handling, AMD ASID
  management and guest memory unmapping.

* bhyve is now usable on systems where one or more CPUs failed to start
  during boot. Previously the hypervisor's per-CPU initialisation failed on
  such systems, even though the remaining CPUs were able to run guests.

* The bhyve UEFI firmware (`bhyve-fw`) has been updated to a build based on
  the EDK II 202608 stable tag. The firmware version is reported in the
  guest's SMBIOS type 0 (BIOS information) record and can be seen from
  within a guest, for example with `smbios -t 0` on illumos or
  `dmidecode -t 0` on Linux.

* The EDK II 202608 firmware provides the UEFI memory attributes protocol,
  which some older boot loaders, including the shim and GRUB shipped with
  Oracle Solaris 11.4, do not handle correctly; such guests fail to boot with
  a page fault in the firmware. The firmware can be told not to provide
  the protocol. For an affected bhyve zone, set:

      extra0="-o lpc.fwcfg=qemu -f opt/org.tianocore/UninstallMemAttrProtocol,string=y"

### Zones

* bhyve-branded zones support a new `bootdiskif` attribute, which allows the
  disk interface model for the boot disk to be selected independently of the
  other disks, new `comN` attributes for configuring additional COM
  ports beyond the console, and new `virtio-consoleN` attributes for
  configuring virtio-console ports.

* Halting a bhyve-branded zone no longer takes an extremely long time if
  the guest does not respond to the shutdown request. The guest is now
  powered off if it has not shut down within 60 seconds.

* emu-branded zones can now pass custom options to the network backend.

* The `timerfd` device is now available within non-global zones, allowing
  software which uses
  [timerfd_create(3C)](https://man.omnios.org/timerfd_create) to run there.

### LX zones

* A number of fixes have been made to the LX brand:
  * `listen()` with a negative backlog now selects the maximum backlog, as
    on Linux, instead of the minimum;
  * zero-length socket addresses are no longer returned to userland;
  * a deadlock in the poll handling of the LX pseudo-terminal driver has
    been fixed;
  * `sched_getaffinity()` may now report offline CPUs, as on Linux, and no
    longer takes a global CPU lock;
  * reading `/proc/<pid>/maps` and cgroup task lists is faster and no
    longer requires global locks, and inotify uses a single clean-up timer
    across all instances instead of one per instance;
  * `/proc/sys/kernel/osrelease` now reports the kernel release string
    instead of the full version string;
  * 32-bit programs that use recent versions of glibc no longer crash on
    their first system call;
  * audit records now show the correct time, instead of a time relative to
    when the zone booted.

### Hardware Support

* OmniOS now correctly identifies the Hyper-V VMBus device when running as a
  guest on Windows Server 2025.

* The system fault-management topology now includes a full PCIe device tree,
  and DIMM identification has been improved. The JEDEC vendor database has
  been updated, DDR5 SPD 1.4 and LPDDR5 SPD 1.3 are supported, and 3DS RDIMM
  module properties are exposed. Topology enumeration failures on some AMD
  systems have also been fixed.

* Smart-card readers which support automatic parameter negotiation now work
  with the `ccid` driver, and `ccidadm list` now explains why a reader is
  shown as unsupported.

* The kernel sensor framework has received a series of fixes making sensor
  devices more reliable across driver attach and detach.

* The `ahci` SATA driver now handles buggy hardware emulators more
  gracefully, improving operation under some hypervisors, and a bug in the
  handling of aborted commands which could leave the driver's record of
  outstanding commands incorrect has been fixed.

* A boot-time panic in the `pchsmbus` Intel SMBus driver on some platforms,
  triggered by an unexpected I/O error, has been fixed.

* A panic at boot when running under VirtualBox has been fixed, and the
  SMBIOS library now validates table sizes more carefully, protecting it
  from malformed firmware tables.

* The `amdzen` driver now determines node and fabric IDs correctly on
  processors with Data Fabric version 4 D2.

### NVMe

* Kernel NVMe support has been updated for the NVMe 2.4 specification, with
  new log pages, features and error codes. The driver is also more robust -
  it now polls the admin completion queue when a command times out, so that
  lost interrupts no longer fail otherwise successful commands, and it logs
  the full controller status if the controller reports a fatal error early
  in attach. It also no longer logs a misleading warning when a drive is
  removed. Panics have also been fixed when booting under recent QEMU
  versions which advertise namespace management support, and on I/O to a
  shared namespace which has been removed from the controller.

* The [nvmeadm(8)](https://man.omnios.org/nvmeadm) utility has been extended
  with many new capabilities:
  * new `measure-phyeye` and `report-phyeye` subcommands for capturing and
    rendering PCIe PHY eye diagrams on supported devices;
  * a new `print-logpage` subcommand with parsable, filterable output for
    decoding log pages;
  * a new `set-feature` subcommand, along with support for getting and
    setting vendor-specific features;
  * `list` can now show physical device locations;
  * decoding of many more log pages, including extended SMART, supported
    commands and features, NVMe-MI, and vendor logs from OCP, Western
    Digital, Micron and Solidigm devices.

### Storage

* The `mpt_sas` driver can now issue writes larger than 1MiB.

### Modular Debugger

* [mdb(1)](https://man.omnios.org/mdb) shell escapes have been substantially
  enhanced. A quote-delimited shell command can now form a stage of a dcmd
  pipeline (for example `::walk thread ! 'head -10' | ::findstack`), can
  be used at the head of a pipeline to generate addresses from an external
  program, and the new `!<` sequence evaluates the output of a shell command
  as debugger commands.

* mdb kernel modules no longer hard-code the maximum CPU count, and the
  kernel debugger correctly identifies processors with IDs above 255, fixing
  debugging on systems with very large numbers of processors.

* A CPU which becomes stuck with the kernel's high-resolution clock lock
  taken can now be debugged, panicked or dumped. Previously such a fault
  caused any code reading the clock, on any CPU, to spin indefinitely,
  hanging the machine with no way to diagnose it.

### Boot Loader

* The illumos boot loader can now be built as `userboot.so`, a shared object
  which allows a host program - such as a bhyve loader process - to boot an
  illumos or other guest directly without firmware.

* Assorted fixes: the EFI loader has a larger dedicated heap for command
  processing, the full cursor state is saved and restored around loader
  screen updates, the in-memory boot archive is always rebuilt from
  scratch, the BIOS loader now produces a stack trace on a panic as the
  UEFI loader already did, and the setup of indexed-colour framebuffers for
  Multiboot2 has been corrected.

* The loader now exposes the addresses of the ACPI root table, the EFI
  system table and the SMBIOS table in the loader environment, as
  `acpi-root-tab`, `efi-systab` and `smbios-address`. The previous
  `acpi.rsdp` variable has been renamed to `acpi-root-tab`.

### Installer

* Installations driven by a profile which lists many packages are now
  noticeably faster, as all of the packages are installed in a single
  `pkg install` invocation.

### Developer Features

* Perl has been updated to version 5.44. Perl extension modules are now
  built to the XPG6 standard and linked via the compiler driver, improving
  compatibility for modules which use compiler support routines, and the
  bundled `Sun::Solaris` modules have been updated to build and run cleanly
  with modern perl.

* Many developer tools have been updated, including GNU binutils 2.47,
  libtool 2.6.2, autoconf 2.73, automake 1.19, nasm 3.02, swig 4.5.0,
  GNU gettext 1.0 and git 2.56.

* The libevent library, which was previously bundled privately with tmux, is
  now delivered as a standalone `library/libevent` package.

* The system linker now merges `.gcc_except_table` sections, fixing C++
  exception handling in objects produced by newer GCC releases.

* C and C++ header compatibility has been improved. C11 `thread_local` no
  longer conflicts with the C++ keyword, C99 maths functions are correctly
  visible to C++ code, and `rpc/xdr.h` no longer pulls in `stdio.h`.
  Programs which include `ucontext.h` first, or which are compiled for the
  XPG4v2 environment, now build correctly and see the correct `sigset_t`
  size on amd64. `strings.h` now provides declarations for `ffsl()` and
  `ffsll()`, and no longer hides interfaces in strict ISO C environments.

* New DDI interfaces are available for driver authors. These include
  [ddi_ncpus_expected(9F)](https://man.omnios.org/ddi_ncpus_expected) for
  sizing per-CPU resources,
  [msgpullup_pad(9F)](https://man.omnios.org/msgpullup_pad) for pulling up
  STREAMS messages with padding, and
  [uio_copyin(9F)](https://man.omnios.org/uio_copyin) and
  [uio_copyout(9F)](https://man.omnios.org/uio_copyout) for copying data
  between userland and the kernel via a `uio_t`.

* Core files no longer contain the second `NOTE` section which described
  the old ioctl-based `/proc` interface. This matches Solaris 11.4 and
  allows recent GDB releases to read illumos core files without
  modification.

* CTF type information is now generated for many more of the libraries
  delivered with OmniOS, including OpenSSL, NSS, NSPR, GMP, net-snmp, unixODBC
  and Python, improving the experience of debugging with `mdb` and DTrace.

* Many manual pages have been added or substantially improved, including new
  pages for the userland `mutex_enter()` family, `door_xcreate(3C)` and
  [userattr(1)](https://man.omnios.org/userattr).

* The `library/python-3/orjson-313` package has been removed. It will remain
  installed if upgrading from a previous release, but will receive no
  further updates.

### Deprecated features

* The `grub` boot loader is deprecated and was removed in the r151048
  release. If you have not yet migrated to the new boot loader, and would like
  assistance, please [get in touch](https://omnios.org/about/contact).

* OpenSSL 1.0.x and 1.1.1 are deprecated and reached end-of-support at the end
  of 2019 and in September 2023 respectively. OmniOS has transitioned to
  OpenSSL 3 and still ships older versions for backwards compatibility, but
  these are maintained solely on a best-efforts basis. If possible, recompile
  software to use OpenSSL 3.

* Python 2 is now end-of-life and will not receive any further updates. The
  `python-27` package is still available for backwards compatibility but is
  maintained only on a best-efforts basis.

* OpenSSH in OmniOS no longer provides support for GSSAPI key exchange.
  This was removed in release r151038.

### Package changes
| Package | Old Version | New Version |
| :------ | :---------- | :---------- |
| compress/gzip | 1.14 | 1.15
| database/sqlite-3 | 3.51.3 | 3.53.4
| developer/build/autoconf | 2.72 | 2.73
| developer/build/automake | 1.18.1 | 1.19
| developer/build/libtool | 2.5.4 | 2.6.2
| developer/dtc | 1.7.2 | 1.8.1
| developer/gnu-binutils | 2.46.0 | 2.47
| developer/macro/cpp | 20240422 | 20260911
| developer/nasm | 2.16.3 | 3.2
| developer/swig | 4.4.1 | 4.5.1
| developer/versioning/git | 2.53.0 | 2.56.0
| developer/versioning/mercurial | 7.2 | 7.2.4
| file/gnu-coreutils | 9.10 | 9.12
| file/gnu-findutils | 4.10.0 | 4.11.0
| library/c++/sigcpp | 3.6.0 | 3.8.1
| library/glib2 | 2.86.4 | 2.88.3
| **library/libevent** | _New_ | 2.1.13
| library/libffi | 3.4.5 | 3.8.0
| library/libidn | 1.43 | 1.44
| library/libmagic | 5.47 | 5.48
| library/libpsl | 0.21.5 | 0.23.3
| library/libtool/libltdl | 2.5.4 | 2.6.2
| library/mpc | 1.3.1 | 1.4.1
| library/nghttp2 | 1.68.1 | 1.70.0
| library/nspr | 4.38.2 | 4.40
| library/perl-5/xml-parser | 2.47 | 2.59
| library/python-3/attrs-313 | 25.4.0 | 26.1.0
| library/python-3/cffi-313 | 2.0.0.1 | 2.1.1.1
| library/python-3/coverage-313 | 7.13.5 | 7.16.2
| library/python-3/cryptography-313 | 46.0.5 | 50.0.2
| library/python-3/idna-313 | 3.11 | 3.20
| library/python-3/jsonrpclib-313 | 1.0.0 | 1.2.0
| library/python-3/jsonschema-313 | 4.17.3 | 4.26.0
| **library/python-3/jsonschema-specifications-313** | _New_ | 2025.9.1
| **library/python-3/maturin-313** | _New_ | 1.15.0
| library/python-3/meson-313 | 1.10.2 | 1.12.1
| ~~library/python-3/orjson-313~~ | 3.11.7 | _Removed_
| library/python-3/packaging-313 | 26.0 | 26.3
| library/python-3/pip-313 | 26.0.1 | 26.2.1
| library/python-3/pycodestyle-313 | 2.14.0 | 2.15.0
| library/python-3/pycurl-313 | 7.45.7 | 7.48.0
| library/python-3/pyopenssl-313 | 26.0.0 | 26.4.0
| library/python-3/rapidjson-313 | 1.20 | 1.25
| **library/python-3/referencing-313** | _New_ | 0.37.0
| **library/python-3/rpds-py-313** | _New_ | 2026.6.3
| library/python-3/setuptools-313 | 82.0.1 | 84.0.0
| library/python-3/setuptools-rust-313 | 1.12.0 | 1.13.0
| library/python-3/tomli-313 | 2.4.0 | 2.4.1
| library/python-3/typing-extensions-313 | 4.15.0 | 4.16.0
| library/readline | 8.3 | 8.3.6
| media/xorriso | 1.5.6.2 | 1.5.8.2
| network/dns/bind | 9.18.47 | 9.20.29
| network/openssh | 10.3.1 | 10.6.1
| network/openssh-server | 10.3.1 | 10.6.1
| network/rsync | 3.5.0 | 3.5.1
| network/socat | 1.8.1.1 | 1.8.1.3
| runtime/java/openjdk21 | 21.0.9 | 21.0.12.1
| runtime/perl | 5.42.2 | 5.44.0
| service/network/chrony | 4.8 | 4.9
| service/network/ntpsec | 1.2.4 | 1.2.5
| shell/bash | 5.3.3 | 5.3.20
| shell/pipe-viewer | 1.10.5 | 1.12.0
| shell/zsh | 5.9 | 5.9.2
| system/bhyve/firmware | 20241101 | 20260825
| system/file | 5.47 | 5.48
| system/library/libdbus-glib | 0.114 | 0.116
| system/library/mozilla-nss | 3.122 | 3.130
| system/library/pcap | 1.10.7 | 1.11.0
| system/management/cloud-init | 24.4.1 | 26.2
| system/pciutils | 3.14.0 | 3.15.0
| system/rsyslog | 8.2602.0 | 8.2608.0
| system/test/fio | 3.41 | 3.43
| **system/test/headertest** | _New_ | 0.5.11
| system/virtualization/open-vm-tools | 13.0.10 | 13.1.0
| system/watch | 4.0.6 | 4.0.7
| terminal/screen | 4.9.1 | 5.0.2
| terminal/tmux | 3.6 | 3.7.3
| text/gawk | 5.3.2 | 5.4.1
| text/gnu-gettext | 0.26 | 1.0
| text/gnu-sed | 4.9 | 4.10
| text/less | 692 | 710
| web/wget2 | 2.2.1 | 2.3.0
