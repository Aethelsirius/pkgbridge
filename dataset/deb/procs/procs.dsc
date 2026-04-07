-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: rust-procs
Binary: procs
Architecture: any
Version: 0.14.10-2
Maintainer: Debian Rust Maintainers <pkg-rust-maintainers@alioth-lists.debian.net>
Uploaders:  NoisyCoil <noisycoil@tutanota.com>
Homepage: https://github.com/dalance/procs
Standards-Version: 4.7.0
Vcs-Browser: https://salsa.debian.org/rust-team/debcargo-conf/tree/master/src/procs
Vcs-Git: https://salsa.debian.org/rust-team/debcargo-conf.git [src/procs]
Build-Depends: debhelper-compat (= 13), dh-sequence-cargo, asciidoctor, dh-shell-completions
Build-Depends-Arch: cargo:native, rustc:native (>= 1.74), libstd-rust-dev, librust-anyhow-1+default-dev, librust-byte-unit-5+default-dev (>= 5.1-~~), librust-chrono-0.4+clock-dev, librust-clap-4+default-dev (>= 4.4-~~), librust-clap-4+derive-dev (>= 4.4-~~), librust-clap-complete-4+default-dev (>= 4.4-~~), librust-console-0.15+default-dev, librust-directories-5+default-dev, librust-dockworker-0.7+default-dev, librust-getch-0.3+default-dev (>= 0.3.1-~~), librust-libc-0.2+default-dev, librust-minus-5+default-dev (>= 5.6-~~), librust-minus-5+search-dev (>= 5.6-~~), librust-minus-5+static-output-dev (>= 5.6-~~), librust-once-cell-1+default-dev, librust-pager-0.16+default-dev (>= 0.16.1-~~), librust-procfs-0.17+default-dev, librust-regex-1+default-dev (>= 1.11-~~), librust-serde-1+default-dev, librust-serde-derive-1+default-dev, librust-termbg-0.6+default-dev (>= 0.6.2-~~), librust-tokio-1+default-dev, librust-tokio-1+rt-dev, librust-toml-0.8+default-dev, librust-unicode-width-0.1+default-dev, librust-uzers-0.12+default-dev, librust-which-6+default-dev
Package-List:
 procs deb utils optional arch=any
Checksums-Sha1:
 2e8143c3fb1b985171bc9d2e34e40190b601b3c2 86918 rust-procs_0.14.10.orig.tar.gz
 2d7ea509c97a25782e245deac323111053d69697 6028 rust-procs_0.14.10-2.debian.tar.xz
Checksums-Sha256:
 f6a2677982576e9810579c303d631e4a9a9ae00bf7d80e5a5578feecb4b35be8 86918 rust-procs_0.14.10.orig.tar.gz
 09829e9c9ec976c7fa920bceaa693df06de82914477ee5b49ea70e91b112c2bc 6028 rust-procs_0.14.10-2.debian.tar.xz
Files:
 408ddb13528898337efccc37d1ef28c0 86918 rust-procs_0.14.10.orig.tar.gz
 81bdb2226a761a45c63b325d8716fcdc 6028 rust-procs_0.14.10-2.debian.tar.xz

-----BEGIN PGP SIGNATURE-----

iHUEARYKAB0WIQTG2tnBBHBfQbhyoL0kh/33+B9MIwUCaCUbaAAKCRAkh/33+B9M
I369AP9b9FC3cCje4z3VVPoaXzaspt6HD0QDNdysV85r7c39RwEAzIvSXhUFkhwP
hpiA8b3po/9qzaUoDWLdXap4SWwIRws=
=j54+
-----END PGP SIGNATURE-----
