-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: syncthing
Binary: golang-github-syncthing-syncthing-dev, syncthing, syncthing-relaysrv, syncthing-discosrv
Architecture: any all
Version: 1.12.1~ds1-4
Maintainer: Debian Go Packaging Team <pkg-go-maintainers@lists.alioth.debian.org>
Uploaders: Alexandre Viau <aviau@debian.org>
Homepage: https://www.syncthing.net/
Standards-Version: 4.1.3
Vcs-Browser: https://salsa.debian.org/go-team/packages/syncthing
Vcs-Git: https://salsa.debian.org/go-team/packages/syncthing.git
Testsuite: autopkgtest-pkg-go
Build-Depends: debhelper (>= 10), dh-exec, dh-golang, golang-any, genxdr, golang-github-rcrowley-go-metrics-dev, golang-github-prometheus-client-golang-dev (>= 0.9.0), golang-github-bkaradzic-go-lz4-dev, golang-golang-x-text-dev, golang-golang-x-net-dev, golang-golang-x-crypto-dev, golang-github-calmh-xdr-dev, golang-github-thejerf-suture-dev (>= 4.0.0), golang-github-vitrun-qart-dev, golang-github-syndtr-goleveldb-dev, golang-github-gobwas-glob-dev (>= 0.2.1), golang-github-jackpal-gateway-dev, golang-github-jackpal-go-nat-pmp-dev, golang-github-d4l3k-messagediff-dev, golang-github-golang-groupcache-dev, golang-github-oschwald-geoip2-golang-dev, golang-github-gogo-protobuf-dev (>= 1.2.1+git20190611.dadb6258), golang-github-lib-pq-dev, golang-github-minio-sha256-simd-dev, golang-github-audriusbutkevicius-pfilter-dev, golang-github-ccding-go-stun-dev (>= 0.1.2), golang-github-chmduquesne-rollinghash-dev (>= 4.0.0), golang-golang-x-time-dev, golang-github-kballard-go-shellquote-dev, golang-github-syncthing-notify-dev, golang-github-sasha-s-go-deadlock-dev, golang-github-go-ldap-ldap-dev (>= 3.2.3), golang-github-maruel-panicparse-dev, golang-github-getsentry-raven-go-dev, golang-github-lucas-clemente-quic-go-dev (>= 0.18.0), golang-github-shirou-gopsutil-dev, golang-github-greatroar-blobloom-dev, golang-siphash-dev, golang-github-miscreant-miscreant.go-dev, fonts-fork-awesome (>= 1.1.5+ds1-2), libjs-bootstrap
Package-List:
 golang-github-syncthing-syncthing-dev deb devel optional arch=all
 syncthing deb utils optional arch=any
 syncthing-discosrv deb utils optional arch=any
 syncthing-relaysrv deb utils optional arch=any
Checksums-Sha1:
 77ebee8f7b3e52594f3328fbeca60ac792db2040 5396600 syncthing_1.12.1~ds1.orig.tar.xz
 d5cf78facffc7a403183dc3e9010548174b0c8bd 32916 syncthing_1.12.1~ds1-4.debian.tar.xz
Checksums-Sha256:
 615b20f5dd562c6cd798f286483c8916e67a5b759708c9b7ba8c8bfa2ea53b87 5396600 syncthing_1.12.1~ds1.orig.tar.xz
 7874f3d31990cf57b360e1829623ce849636796161eb2159b80f7d4b0eb147c6 32916 syncthing_1.12.1~ds1-4.debian.tar.xz
Files:
 be31e66a3ba4bedb6508d9a89b733748 5396600 syncthing_1.12.1~ds1.orig.tar.xz
 00412ccafbcf15ee166fee624d67bbed 32916 syncthing_1.12.1~ds1-4.debian.tar.xz
Go-Import-Path: github.com/syncthing/syncthing

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEB0B3ii38SjnAyLyMjysRPGU1xacFAmD7KDwACgkQjysRPGU1
xaf4ig/8CmuxY2EKiKGkBFKP6xOENPFLytGSJulii7rrugC7brgNRE6uroZgVxp1
k6Q65NMrJtOfLleJCg8RwkEHK9++H/nuDkc/TQ6jEslbOiGNGf7aDjvPnJAqx2Qp
1xDr67rPliUng+GGbQx6bcHLbaeBNnAaS5bNQiyByl0wWX5ZLh67MVgyMWgfZaPr
3TgXiwnvL94a7i15dlEAYTzxPiObbSwEM8QOdgi/ZHXlEFW5MzmkEE2dCHtQDqj3
0cnGrpiwceiGewRoCbM/DM9vo2t0KZVMsVnt9GtHwA8dd3VUrHUqEmERvDn4nNCl
F16OPzS6ZgwMhXdG4YJ+clA/hLsVavssfKYbw1l7kUqO6KepN9kGUy29yGpb3Jre
5WeaCxuSs5JAnqhxamBSnj3qnCbZp7Hj5yD1T1HFumEZweB1Vr54ISswNFMGmv4z
niPy5yq4g4vrDHv8jWI5Z8w8P6CWopwLlff331g0pdwD1MORysp0uXtX4i5yCsSu
Qj1d6I99mxveUJErg2WKmUJW5bTOLi9/gMiQmaE3uVMnDU/25FCip9b/IeeS0bOh
j4xmatHdxcAyTk7Ipgu3ntKuINJKb1pmPZDkXlseH3lYUORWKGH+7X8FFUJDfo6f
iJ0NIAx3SIeCwpcsU6Nq9NpVqI7jXF0iDMMHhiD5B87KxNzYEEs=
=fEmE
-----END PGP SIGNATURE-----
