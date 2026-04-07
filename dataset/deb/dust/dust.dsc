-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: rust-du-dust
Binary: du-dust
Architecture: any
Version: 1.2.0-2
Maintainer: Debian Rust Maintainers <pkg-rust-maintainers@alioth-lists.debian.net>
Uploaders:  Sylvestre Ledru <sylvestre@debian.org>, Alexander Kjäll <alexander.kjall@gmail.com>, NoisyCoil <noisycoil@tutanota.com>
Homepage: https://github.com/bootandy/dust
Standards-Version: 4.7.0
Vcs-Browser: https://salsa.debian.org/rust-team/debcargo-conf/tree/master/src/du-dust
Vcs-Git: https://salsa.debian.org/rust-team/debcargo-conf.git [src/du-dust]
Build-Depends: debhelper-compat (= 13), dh-sequence-cargo, dh-shell-completions
Build-Depends-Arch: cargo:native, rustc:native, libstd-rust-dev, librust-ansi-term-0.12+default-dev, librust-chrono-0.4+default-dev, librust-clap-4+default-dev (>= 4.4-~~), librust-clap-complete-4+default-dev (>= 4.4-~~), librust-clap-mangen-0.2+default-dev, librust-config-file-0.2+default-dev, librust-ctrlc-3+default-dev (>= 3.4-~~), librust-directories-5+default-dev, librust-lscolors-0.20+ansi-term-dev, librust-lscolors-0.20+default-dev, librust-portable-atomic-1+default-dev (>= 1.4-~~), librust-rayon-1+default-dev, librust-regex-1+default-dev, librust-serde-1+default-dev, librust-serde-1+derive-dev, librust-serde-json-1+default-dev, librust-stfu8-0.2+default-dev, librust-sysinfo-0.30+default-dev, librust-terminal-size-0.4+default-dev, librust-thousands-0.2+default-dev, librust-unicode-width-0.1+default-dev
Package-List:
 du-dust deb utils optional arch=any
Checksums-Sha1:
 5a4bd2f4f27e556bc5569a2a5765503a3529a498 116522 rust-du-dust_1.2.0.orig.tar.gz
 a73ff40111ed5cda34e88f6cb64bdae2af31b465 3692 rust-du-dust_1.2.0-2.debian.tar.xz
Checksums-Sha256:
 2d70c1bd0f51804e912349472cfd02f079ccabbc5d2d2feb94a71a197750a3db 116522 rust-du-dust_1.2.0.orig.tar.gz
 852a20cadae8773650f8f4a5bde37fd212e2f11955c53d02847b6f10926eccd7 3692 rust-du-dust_1.2.0-2.debian.tar.xz
Files:
 42b5aab7a7d07bde6030dfa1807d47b5 116522 rust-du-dust_1.2.0.orig.tar.gz
 1e6f284653782e878d1d6d27eba9c535 3692 rust-du-dust_1.2.0-2.debian.tar.xz

-----BEGIN PGP SIGNATURE-----

iHUEARYKAB0WIQTG2tnBBHBfQbhyoL0kh/33+B9MIwUCaCUZqgAKCRAkh/33+B9M
I3qBAP9e67YF83y+yMeltspYWdQicIhif6EyqjOJFM6hFIzodQEApVa1b/25WkJr
p1bp4zP2oPnXor0vMeDGzK/Q6ywIegs=
=tvAD
-----END PGP SIGNATURE-----
