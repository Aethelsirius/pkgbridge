-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: rust-just
Binary: librust-just-dev, just
Architecture: any
Version: 1.40.0-1
Maintainer: Debian Rust Maintainers <pkg-rust-maintainers@alioth-lists.debian.net>
Uploaders:  Blair Noctis <ncts@debian.org>
Homepage: https://github.com/casey/just
Standards-Version: 4.7.0
Vcs-Browser: https://salsa.debian.org/rust-team/debcargo-conf/tree/master/src/just
Vcs-Git: https://salsa.debian.org/rust-team/debcargo-conf.git [src/just]
Testsuite: autopkgtest
Testsuite-Triggers: dh-cargo, librust-executable-path-1+default-dev, librust-pretty-assertions-1+default-dev, librust-temptree-0.2+default-dev, librust-which-6+default-dev, rustc
Build-Depends: debhelper-compat (= 13), dh-sequence-cargo, dh-shell-completions
Build-Depends-Arch: cargo:native, rustc:native (>= 1.74), libstd-rust-dev, librust-ansi-term-0.12+default-dev, librust-blake3-1+default-dev (>= 1.5.0-~~), librust-blake3-1+mmap-dev (>= 1.5.0-~~), librust-blake3-1+rayon-dev (>= 1.5.0-~~), librust-camino-1+default-dev (>= 1.0.4-~~), librust-chrono-0.4+default-dev (>= 0.4.38-~~), librust-clap-4+default-dev (>= 4.5-~~), librust-clap-4+derive-dev (>= 4.5-~~), librust-clap-4+env-dev (>= 4.5-~~), librust-clap-4+wrap-help-dev (>= 4.5-~~), librust-clap-complete-4+default-dev (>= 4.5.40-~~), librust-clap-mangen-0.2+default-dev (>= 0.2.20-~~), librust-ctrlc-3+default-dev (>= 3.1.1-~~), librust-ctrlc-3+termination-dev (>= 3.1.1-~~), librust-derive-where-1+default-dev (>= 1.2.7-~~), librust-dirs-5+default-dev, librust-dotenvy-0.15+default-dev, librust-edit-distance-2+default-dev, librust-heck-0.4+default-dev, librust-is-executable-1+default-dev, librust-lexiclean-0.0+default-dev (<< 0.0.2-~~), librust-lexiclean-0.0+default-dev (>= 0.0.1-~~), librust-libc-0.2+default-dev, librust-num-cpus-1+default-dev (>= 1.15.0-~~), librust-once-cell-1+default-dev (>= 1.19.0-~~), librust-percent-encoding-2+default-dev (>= 2.3.1-~~), librust-rand-0.8+default-dev, librust-regex-1+default-dev (>= 1.10-~~), librust-rustversion-1+default-dev, librust-semver-1+default-dev (>= 1.0.20-~~), librust-serde-1+default-dev (>= 1.0.130-~~), librust-serde-1+derive-dev (>= 1.0.130-~~), librust-serde-1+rc-dev (>= 1.0.130-~~), librust-serde-json-1+default-dev (>= 1.0.68-~~), librust-sha2-0.10+default-dev, librust-shellexpand-3+default-dev (>= 3.1.0-~~), librust-similar-2+default-dev (>= 2.1.0-~~), librust-similar-2+unicode-dev (>= 2.1.0-~~), librust-snafu-0.7+default-dev (>= 0.7.1-~~), librust-strum-0.26+default-dev, librust-strum-0.26+derive-dev, librust-target-2+default-dev, librust-tempfile-3+default-dev, librust-typed-arena-2+default-dev (>= 2.0.1-~~), librust-unicode-width-0.1+default-dev (>= 0.1.14-~~), librust-uuid-1+default-dev, librust-uuid-1+v4-dev
Package-List:
 just deb devel optional arch=any
 librust-just-dev deb rust optional arch=any
Checksums-Sha1:
 152e71b7a7c453909daac85623a43f45cefbb8ca 276476 rust-just_1.40.0.orig.tar.gz
 f1174be73598ad32751939af79d8bb00220487b4 4184 rust-just_1.40.0-1.debian.tar.xz
Checksums-Sha256:
 ecd0393c6da660eb7f6fee2b66c84cd2700013d830b17e5c207d77de9f8b690e 276476 rust-just_1.40.0.orig.tar.gz
 a9fa593a21c987b3c833b836f5f3fae2af27ca3d2a2db4499c9b9087aa7404fc 4184 rust-just_1.40.0-1.debian.tar.xz
Files:
 6c775b1beac4afdebf47c1ef1160761d 276476 rust-just_1.40.0.orig.tar.gz
 37fc944189a649b3adcf9e9feb93291d 4184 rust-just_1.40.0-1.debian.tar.xz


-----BEGIN PGP SIGNATURE-----

iHUEARYKAB0WIQScTWEJ927Sl0a/hB7sV97Kb1Pv6QUCZ84ELAAKCRDsV97Kb1Pv
6W3zAP90nS/llRZkhkk5ol19HxiR3SMMWHrlTXouBdtm1G8E3wEA1HdmI8QVNwfK
ZHcG5GY6VjSCARHGMnNjBg37r0wDhQs=
=FYrB
-----END PGP SIGNATURE-----
