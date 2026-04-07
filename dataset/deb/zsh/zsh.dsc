-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: zsh
Binary: zsh-common, zsh, zsh-doc, zsh-static, zsh-dev
Architecture: any all
Version: 5.8-6+deb11u1
Maintainer: Debian Zsh Maintainers <pkg-zsh-devel@lists.alioth.debian.org>
Uploaders: Michael Prokop <mika@debian.org>, Axel Beckert <abe@debian.org>, Frank Terbeck <ft@bewatermyfriend.org>, Richard Hartmann <richih@debian.org>
Homepage: https://www.zsh.org/
Standards-Version: 4.5.1
Vcs-Browser: https://salsa.debian.org/debian/zsh
Vcs-Git: https://salsa.debian.org/debian/zsh.git -b debian
Testsuite: autopkgtest
Testsuite-Triggers: libcap-dev, libelf-dev, libgdbm-dev, libncursesw5-dev, libpcre3-dev
Build-Depends: bsdextrautils | bsdmainutils (<< 12~), debhelper-compat (= 13), dpkg-dev (>= 1.16.2~), groff, groff-base, libcap-dev [linux-any], libelf-dev, libgdbm-dev, libncursesw5-dev, libpcre3-dev
Build-Depends-Indep: cm-super-minimal, ghostscript, texinfo (>= 5~), texlive-fonts-recommended, texlive-latex-base, texlive-latex-recommended, yodl (>= 3.08.01) | yodl (<< 3.08.00)
Package-List:
 zsh deb shells optional arch=any
 zsh-common deb shells optional arch=all
 zsh-dev deb libdevel optional arch=any
 zsh-doc deb doc optional arch=all
 zsh-static deb shells optional arch=any
Checksums-Sha1:
 966ea0498fb94140f3caf12af88e98b0e4d02078 3193284 zsh_5.8.orig.tar.xz
 acb1347f243ba867d7a1de9723828cb5f7fa2c4b 488 zsh_5.8.orig.tar.xz.asc
 baee5e8472c6fc0e35d2c2609588e681049562f2 92800 zsh_5.8-6+deb11u1.debian.tar.xz
Checksums-Sha256:
 dcc4b54cc5565670a65581760261c163d720991f0d06486da61f8d839b52de27 3193284 zsh_5.8.orig.tar.xz
 f5653b4f4ed5c23cce19cd57503eb4cd77fd3fb4bcb56f9da318263ef4636105 488 zsh_5.8.orig.tar.xz.asc
 5509d325839f3be3be53afa72be2a38f493f4cfbd122837cf8357002a6791676 92800 zsh_5.8-6+deb11u1.debian.tar.xz
Files:
 e02a5428620b3dd268800c7843b3dd4d 3193284 zsh_5.8.orig.tar.xz
 79d276be0816de65dd97f62becd5be98 488 zsh_5.8.orig.tar.xz.asc
 9d512789bee8af1087d931de7292d0a3 92800 zsh_5.8-6+deb11u1.debian.tar.xz

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEERoyJeTtCmBnp12Ema+Zjx1o1yXUFAmIMUeYACgkQa+Zjx1o1
yXVA7BAAgjcHIEF4poZPHdxmEPUx2QGqBayhXQP2a1iJVTC9rkeZoin32zT/lsgg
wtO873/WCOBv0JIhBitheCEFJbmIb2hoaS96VZo4miJDs+h6yDbCS4P0vWecjNyu
8xd7s83t5AsGSfe37hW+mW7ayYz9G1tPY2X++UpUWSx+I/IO5a1zmmPYsTVTceQD
2/Pg9JYlIhbfzQsm1AiCh5FqXOYlACDNMGaFQawfLeaNwM1zPuCu1vPX4iEwpC2W
f8T8R7pn50szSkxWF2j1mWeMx6CUZ1MZnkkaQq1767thaauu2El+4bvR7NVzURgV
53pZac1MSPqGr4KFvVIbXAf/6pEl0trhl+Z0xY6We+/Lvpl/vEs9w+46nWcpQR29
LzSAizIoi/YqjSagSkzvuCTalm8ImXbjKvYencpTombIJhxYLctNQiN6WrM4B5dQ
uxlk2NjjTCWOS+HemjWXOo9vV36qfgtcU4qsdvU9XThXsxFg4Ft41HXinEKnfzvD
80tcWqkFWQRZyNEpH/Tw/tudoIA23G8I/I99YcZARZIyrM7lzzu5hY/bZQDLqZZI
gQiaaUGxDt5Eiqxu5GcT7hb12wbaV+qPQ1io09L7Y0zjbbwZVeiw+qOx2J2dhg3B
myemrMfJwfutGr3tyXDklVWz4UwJfeTKNtbZafaiaAaxOTIRLK8=
=402C
-----END PGP SIGNATURE-----
