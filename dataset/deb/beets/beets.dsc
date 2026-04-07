-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: beets
Binary: beets, beets-doc
Architecture: all
Version: 1.4.9-7
Maintainer: Python Applications Packaging Team <python-apps-team@lists.alioth.debian.org>
Uploaders:  Stefano Rivera <stefanor@debian.org>, Ryan Kavanagh <rak@debian.org>
Homepage: http://beets.io/
Standards-Version: 4.5.0
Vcs-Browser: https://salsa.debian.org/python-team/applications/beets
Vcs-Git: https://salsa.debian.org/python-team/applications/beets.git
Testsuite: autopkgtest
Testsuite-Triggers: @builddeps@
Build-Depends: debhelper-compat (= 12), dh-python, python3-all, python3-bs4, python3-flask, python3-jellyfish, python3-mock, python3-mpd, python3-munkres, python3-musicbrainzngs, python3-mutagen (>= 1.45), python3-pylast, python3-rarfile, python3-responses, python3-setuptools, python3-sphinx, python3-unidecode, python3-xdg, python3-yaml
Package-List:
 beets deb sound optional arch=all
 beets-doc deb doc optional arch=all
Checksums-Sha1:
 b23d8549673a54e244174dc8c406671f96d3a665 1494459 beets_1.4.9.orig.tar.gz
 d095a764b19c66a34170da34897274ad6291c261 11304 beets_1.4.9-7.debian.tar.xz
Checksums-Sha256:
 d29b432cab0c80947b5229f548762948c4dd4a430e5d02760bfeb95da3cc8054 1494459 beets_1.4.9.orig.tar.gz
 0f27f724087be20a9ac4d82cb2ce8ef26576d67c46978459e8a98a196b7aee19 11304 beets_1.4.9-7.debian.tar.xz
Files:
 1218fb28fc270f59a6054135099a69f1 1494459 beets_1.4.9.orig.tar.gz
 c2fe29ea9fc382231fb1319fc16a8351 11304 beets_1.4.9-7.debian.tar.xz

-----BEGIN PGP SIGNATURE-----

iHUEARYKAB0WIQTumtb5BSD6EfafSCRHew2wJjpU2AUCXzQ6xgAKCRBHew2wJjpU
2JxoAP4uUHGgXWQc0elA27XAa7Ermia8b2C0e95cAm+YB67vtQD/b44Wq6pH+qoA
rD5scSIYnPZ8v2ezJWL3WC8v3I/pQwY=
=ck5e
-----END PGP SIGNATURE-----
