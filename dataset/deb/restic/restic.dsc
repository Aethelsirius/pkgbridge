-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: restic
Binary: restic
Architecture: any
Version: 0.11.0-1
Maintainer: Debian Go Packaging Team <pkg-go-maintainers@lists.alioth.debian.org>
Uploaders: Félix Sipma <felix+debian@gueux.org>, Michael Stapelberg <stapelberg@debian.org>
Homepage: https://github.com/restic/restic
Standards-Version: 4.4.1
Vcs-Browser: https://salsa.debian.org/go-team/packages/restic
Vcs-Git: https://salsa.debian.org/go-team/packages/restic.git
Build-Depends: debhelper-compat (= 12), dh-golang, golang-any, golang-bazil-fuse-dev, golang-github-azure-azure-sdk-for-go-dev, golang-github-cenkalti-backoff-dev (<< 4.0.0), golang-github-cespare-xxhash-dev, golang-github-elithrar-simple-scrypt-dev, golang-github-google-go-cmp-dev, golang-github-hashicorp-golang-lru-dev, golang-github-juju-ratelimit-dev, golang-github-kurin-blazer-dev, golang-github-mattn-go-isatty-dev, golang-github-minio-minio-go-v7-dev, golang-github-ncw-swift-dev (>= 1.0.47~), golang-github-pkg-errors-dev, golang-github-pkg-sftp-dev, golang-github-pkg-xattr-dev, golang-github-restic-chunker-dev (>= 0.2.0), golang-github-spf13-cobra-dev (>= 0.0.1), golang-github-spf13-pflag-dev, golang-golang-x-crypto-dev, golang-golang-x-net-dev, golang-golang-x-oauth2-dev, golang-golang-x-sys-dev, golang-google-cloud-dev, golang-google-api-dev, golang-gopkg-tomb.v2-dev, golang-siphash-dev, sphinx-common, python3-sphinx, python3-sphinx-rtd-theme
Package-List:
 restic deb utils optional arch=any
Checksums-Sha1:
 bf449a69227952747e1db2acf0f8747f0722a9b6 23760619 restic_0.11.0.orig.tar.gz
 c0d4265f84d764f8a2af77513975abe60285315d 833 restic_0.11.0.orig.tar.gz.asc
 e96360da74dfc98463a6e6139c3851fac9cac66f 12060 restic_0.11.0-1.debian.tar.xz
Checksums-Sha256:
 73cf434ec93e2e20aa3d593dc5eacb221a71d5ae0943ca59bdffedeaf238a9c6 23760619 restic_0.11.0.orig.tar.gz
 37fb75e1d26f7ab7529af569744c9858be390643b2351958b760dc8d4ef4a96a 833 restic_0.11.0.orig.tar.gz.asc
 f1467191dd9f200bec494f59465a9a6286b7a73b0480f878f5182d6ff17d5e1f 12060 restic_0.11.0-1.debian.tar.xz
Files:
 659aa4070a6725ba9b868bf92ebc9e9c 23760619 restic_0.11.0.orig.tar.gz
 6d022043e3d6e55b675e686d6a493498 833 restic_0.11.0.orig.tar.gz.asc
 b22f363ee9add4579811f2e2f83567f5 12060 restic_0.11.0-1.debian.tar.xz
Go-Import-Path: github.com/restic/restic
Dgit: 1ea2f40d14fce2de346995763fc485cfe8b9b8b7 debian archive/debian/0.11.0-1 https://git.dgit.debian.org/restic

-----BEGIN PGP SIGNATURE-----

iHUEARYKAB0WIQR6zeIsS8L0XLQfqiQBpfxHUdFE8AUCYB0C0AAKCRABpfxHUdFE
8JWxAQDcnazFOwqZoPSZ2D2ZoCa2D2eysHXomni8cnf4hDMR3QEAiwx2ZxOAAmkm
oeQZ2YJ9GEzaaU6MunyaR1nfrYPrSwA=
=8iBX
-----END PGP SIGNATURE-----
