-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: clamav
Binary: clamav-base, clamav-docs, clamav, libclamav-dev, libclamav9, clamav-daemon, clamdscan, clamav-testfiles, clamav-freshclam, clamav-milter
Architecture: any all
Version: 0.103.10+dfsg-0+deb11u1
Maintainer: ClamAV Team <pkg-clamav-devel@lists.alioth.debian.org>
Uploaders: Michael Meskes <meskes@debian.org>, Michael Tautschnig <mt@debian.org>, Scott Kitterman <scott@kitterman.com>, Sebastian Andrzej Siewior <sebastian@breakpoint.cc>, Andreas Cadhalpun <Andreas.Cadhalpun@googlemail.com>
Homepage: https://www.clamav.net/
Standards-Version: 4.5.0
Vcs-Browser: https://salsa.debian.org/clamav-team/clamav
Vcs-Git: https://salsa.debian.org/clamav-team/clamav.git
Testsuite: autopkgtest
Build-Depends: automake, check, debhelper-compat (= 12), dh-apparmor, dh-strip-nondeterminism, libbz2-dev, libcurl4-openssl-dev, libjson-c-dev | libjson0-dev, libltdl-dev, libmilter-dev, libmspack-dev, libncurses-dev, libpcre2-dev, libssl-dev, libsystemd-dev [linux-any], libtfm-dev, libxml2-dev, perl:native, pkg-config, po-debconf, zlib1g-dev
Package-List:
 clamav deb utils optional arch=any
 clamav-base deb utils optional arch=all
 clamav-daemon deb utils optional arch=any
 clamav-docs deb doc optional arch=all
 clamav-freshclam deb utils optional arch=any
 clamav-milter deb utils optional arch=any
 clamav-testfiles deb utils optional arch=all
 clamdscan deb utils optional arch=any
 libclamav-dev deb libdevel optional arch=any
 libclamav9 deb libs optional arch=any
Checksums-Sha1:
 33509335f74b499173c333e00cce492a2b257911 7132708 clamav_0.103.10+dfsg.orig.tar.xz
 65774caedbe98cb4d91bcb00db7a507671c832e4 221048 clamav_0.103.10+dfsg-0+deb11u1.debian.tar.xz
Checksums-Sha256:
 5f1b04358d6ad7c37f96ae798a7421ca97391c045d9b89a75b33b8f9c9a5e7fd 7132708 clamav_0.103.10+dfsg.orig.tar.xz
 8a05581b4e93557996103bf0b90a784bf4fea2eed1fafaaf8ad453e7658b6de5 221048 clamav_0.103.10+dfsg-0+deb11u1.debian.tar.xz
Files:
 91f9550120f69b1cd578a4f34a023ef0 7132708 clamav_0.103.10+dfsg.orig.tar.xz
 8ae5092eaef32f4ac0d2255d1d271c8a 221048 clamav_0.103.10+dfsg-0+deb11u1.debian.tar.xz

-----BEGIN PGP SIGNATURE-----

iQGzBAEBCgAdFiEEV4kucFIzBRM39v3RBWQfF1cS+lsFAmT8kOkACgkQBWQfF1cS
+lvtpwwAkpmjmAm0dRLP/XHjyX9qL2hLMDglSy5DETpXwNOmEB5/yic/5N3HCsgJ
hsi1ImLsR8SyVvAklAzrHTepqVMJuhbIFzWfOWyS8z8Q2c5WNlIvmDRN43jgUEKW
Tub5t1IM24DXTcn6OzpPULd5vBSYFB8lTLo7xu1fPA657vdTHAEp0com8aHQkU5G
B5KrnLJdsRoeheFhFvRqF8+ZI7iLel65AhFvKsHrS3No+r30H4Y7Ijr5JFQzxdx9
2DGuyQ72cFOBeCI2LOrryOGz8NQ6dGTm0u9RFm4SQXSwC0zeAD7NY9RgvrIKV1LR
pQHucti6XQQAb+uehNxfXf0Lgqgc8wxBa9CNDpeRWbNN+eRVYyS5YOkCchVwGnfa
f9ZLnMG+30qg2DwP770Vfsq8rHr0prEvTBHcJXIJZ2HuyFe8B01UjB9mC4m/LIh3
4SnBIXi61oi68KQrHKwV1roI3j1lTO9Mm/aO4lCprIMHF4jNXTCjy/kgbFbvYkVy
pnt3vP8q
=afqL
-----END PGP SIGNATURE-----
