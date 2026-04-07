-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: sccache
Binary: sccache
Architecture: any
Version: 0.4.0~~pre6-1
Maintainer: Jonas Smedegaard <dr@jones.dk>
Uploaders:  Blair Noctis <n@sail.ng>,
Homepage: https://github.com/mozilla/sccache
Standards-Version: 4.6.2
Vcs-Browser: https://salsa.debian.org/debian/sccache
Vcs-Git: https://salsa.debian.org/debian/sccache.git
Build-Depends: debhelper-compat (= 13), dh-cargo, help2man <!nodoc>, librust-assert-cmd-2+default-dev <!nocheck>, librust-anyhow-1+default-dev, librust-ar-0.9+default-dev, librust-async-trait-0.1+default-dev (>= 0.1.52), librust-atty-0.2+default-dev, librust-base64-0.13+default-dev, librust-bincode-1+default-dev, librust-blake3-1+default-dev, librust-bstr+default-dev, librust-byteorder-1+default-dev, librust-bytes-1+default-dev, librust-chrono-0.4+default-dev, librust-clap-4+default-dev, librust-counted-array-0.1+default-dev, librust-daemonize-0.4+default-dev, librust-directories-4+default-dev, librust-env-logger-0.9+default-dev, librust-filetime-0.2+default-dev, librust-futures-0.3+default-dev, librust-futures-locks-0.7+default-dev, librust-http-0.2+default-dev, librust-itertools-0.10+default-dev <!nocheck>, librust-jobserver-0.1+default-dev, librust-lazy-static-1+default-dev, librust-libc-0.2+default-dev, librust-linked-hash-map-0.5+default-dev, librust-log-0.4+default-dev, librust-num-cpus-1+default-dev, librust-number-prefix-0.4+default-dev, librust-predicates-2+default-dev <!nocheck>, librust-rand-0.8+default-dev, librust-regex-1+default-dev, librust-retry-2+default-dev, librust-semver-0.9+default-dev, librust-serde-1+default-dev, librust-serde-derive-1+default-dev, librust-serde-json-1+default-dev, librust-serial-test-0.9+default-dev <!nocheck>, librust-strip-ansi-escapes-0.1+default-dev, librust-tar-0.4+default-dev, librust-tempfile-3+default-dev, librust-tokio-1+default-dev, librust-tokio-1+io-util-dev, librust-tokio-1+macros-dev, librust-tokio-1+net-dev, librust-tokio-1+process-dev, librust-tokio-1+rt-multi-thread-dev, librust-tokio-1+time-dev, librust-tokio-serde-0.8+default-dev, librust-tokio-util-0.7+codec-dev, librust-tokio-util-0.7+default-dev, librust-tokio-util-0.7+io-dev, librust-toml-0.5+default-dev, librust-tower-0.4+default-dev, librust-uuid-1+default-dev, librust-uuid-1+v4-dev, librust-walkdir-2+default-dev, librust-which-4-dev, librust-zip-0.6-dev, librust-zstd-0.12+default-dev, libstring-shellquote-perl
Package-List:
 sccache deb devel optional arch=any
Checksums-Sha1:
 bda96a87ad77af0797d5dd595e6e0d9bdac36a1b 290069 sccache_0.4.0~~pre6.orig.tar.gz
 be15b1f5a58311057081f9ba58452a3a8d900200 17900 sccache_0.4.0~~pre6-1.debian.tar.xz
Checksums-Sha256:
 f49db9fc73bec7dc3d81c6b37dd3e249544bc2778d1544f8b379507e1a14b5f0 290069 sccache_0.4.0~~pre6.orig.tar.gz
 084c04b137fd2993ca8ed32e490b68ee7611957adb3cc19b2b192b540c511634 17900 sccache_0.4.0~~pre6-1.debian.tar.xz
Files:
 caa888a07da2fabffe344523a7861c97 290069 sccache_0.4.0~~pre6.orig.tar.gz
 40639a2405f7c45ab0bc70859ca6b64f 17900 sccache_0.4.0~~pre6-1.debian.tar.xz

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEn+Ppw2aRpp/1PMaELHwxRsGgASEFAmPSrxsACgkQLHwxRsGg
ASGRKw/7B16ROzpYRKuNVhL3+AUVZ/czmQ64JSW/YQKDFxJEJWdYGX+rIh6QLwum
nY+Ojn9z9Vhpl4zl27oJIYJA1m4Krqn8nYA7A6IoOjQhj6R/0h0C2ftz6uRwizVZ
uVlu56OLF/c4jX6f/DA1dXZoyLdyhg9jw+6ifQUrCyB/k1FI+odYZeCZnMNdsRWq
S4xq7q02ln0lww6FfIsZuhMJTwzSqSAl4a5wA9E9G3+E+jDc1h4pLmHVpGPQ+y5/
X1Kz4WxBgRpefI1n1S+kSsEY5NjK/jgkEzVtxrsuQIZ9cgjeyuTf6pmOXil3mN63
O6p8ncAPrOGOnBOIDjGiUmtzvjYa3zAKLjmxfR46cSltM6Yw1OIB2TOcg7mHgUBp
4QXmnSYlkEjhep/+n8GuTBW9S8apqkVQGzBZxiHJqRmUH/MEGX6Q6+UifUDZqRXT
166Pk0NfP3DpLOmIvvRH/zz+TPhYKLBaNvEb8h+mphOQj9BGVHR+2FU7YhUs6VvL
iI6svS1DGaCpGJcsLGwc+lb8JIWYrAgKaTrIWpDHNBr4pcPh5lO+P9cttsfgelVX
WqklBbUjn0BLsc9mQVwxIz4KoMtnRA9NLXhYLjpkCIaxLixevAaAF10YDlCqNqK3
FALUOfDeLuL8Y1XzUw/o0y7Prh6r5+2gUl3j1SJBVzQ9usJ/4qU=
=gtBc
-----END PGP SIGNATURE-----
