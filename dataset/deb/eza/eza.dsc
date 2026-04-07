-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: rust-eza
Binary: librust-eza-dev, eza
Architecture: any
Version: 0.21.0-1
Maintainer: Debian Rust Maintainers <pkg-rust-maintainers@alioth-lists.debian.net>
Uploaders:  Ximin Luo <infinity0@debian.org>, Sylvestre Ledru <sylvestre@debian.org>, kpcyrd <git@rxv.cc>
Homepage: https://github.com/eza-community/eza
Standards-Version: 4.7.0
Vcs-Browser: https://salsa.debian.org/rust-team/debcargo-conf/tree/master/src/eza
Vcs-Git: https://salsa.debian.org/rust-team/debcargo-conf.git [src/eza]
Testsuite: autopkgtest
Testsuite-Triggers: dh-cargo, librust-criterion-0.5+default-dev, librust-criterion-0.5+html-reports-dev, librust-trycmd-0.14+default-dev, rustc
Build-Depends: debhelper-compat (= 13), dh-sequence-cargo, debhelper (>= 13), pandoc, bash-completion, fish-common, pkgconf
Build-Depends-Arch: cargo:native, rustc:native (>= 1.81.0), libstd-rust-dev, librust-ansi-width-0.1+default-dev, librust-backtrace-0.3+default-dev, librust-chrono-0.4+clock-dev, librust-dirs-5+default-dev, librust-git2-0-dev, librust-glob-0.3+default-dev, librust-libc-0.2+default-dev, librust-locale-0.2+default-dev, librust-log-0.4+default-dev, librust-natord-plus-plus-2+default-dev, librust-nu-ansi-term-0.50+default-dev (>= 0.50.1-~~), librust-nu-ansi-term-0.50+derive-serde-style-dev (>= 0.50.1-~~), librust-nu-ansi-term-0.50+serde-dev (>= 0.50.1-~~), librust-number-prefix-0.4+default-dev, librust-once-cell-1+default-dev, librust-palette-0.7+std-dev, librust-path-clean-1+default-dev (>= 1.0.1-~~), librust-percent-encoding-2+default-dev (>= 2.3.1-~~), librust-phf-0.11+default-dev (>= 0.11.2-~~), librust-phf-0.11+macros-dev (>= 0.11.2-~~), librust-plist-1-dev (>= 1.7.0-~~), librust-proc-mounts-0.3+default-dev, librust-rayon-1+default-dev (>= 1.10.0-~~), librust-serde-1+default-dev, librust-serde-1+derive-dev, librust-serde-norway-0.9+default-dev, librust-terminal-size-0.4+default-dev, librust-timeago-0.4-dev, librust-unicode-width-0+default-dev, librust-uutils-term-grid-0.6+default-dev, librust-uzers-0.12+default-dev (>= 0.12.1-~~), librust-zoneinfo-compiled-0.5+default-dev (>= 0.5.1-~~)
Package-List:
 eza deb utils optional arch=any
 librust-eza-dev deb rust optional arch=any
Checksums-Sha1:
 9fcdc3262e788d22f5a490fa3d5d55bbf26a8dc3 211920 rust-eza_0.21.0.orig.tar.gz
 ed3899a81972d5700ab20fe96d0ea6a00f573132 10528 rust-eza_0.21.0-1.debian.tar.xz
Checksums-Sha256:
 2b0168caadbc3caa4a8a0f63bffc38931aa13c8e324b294ec93839187c626ff1 211920 rust-eza_0.21.0.orig.tar.gz
 1c85f829dd3a71e85fffe0828045b54966384b07de73a3769c9a83bcde530618 10528 rust-eza_0.21.0-1.debian.tar.xz
Files:
 95c3c7af722c3765e5c0deac41c36aac 211920 rust-eza_0.21.0.orig.tar.gz
 c6ea3267374ab8cbec3429fe2dd13ebb 10528 rust-eza_0.21.0-1.debian.tar.xz

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEtg21mU05vsTRqVzPfmUo2nUvG+EFAmfy20YACgkQfmUo2nUv
G+GuYw/9H5xSh02hrlKDK2mqYNEMRWFMgybcZoUtqbAoIZxrCW/tTbiFeJ6ZI+U2
MVrhVyhcSaQ9BQx9ciu8Mdlu3WvPMOhXFfdYOUQb6H1kzIxCVIuU2kLFCOdDTLHc
1x6weBxrMTZ0B8ZvD0trNm7HXbg8fnBYbC6p+yV5hotj+OJkK/qxyL0ISSd+heZL
OoaizmC9uZk3H3NQNIC1ziAwQ7zuS4sO+4c4FxHnTPuAH29Y8ZWjqptZ+WBLLG3A
am5BJ+jNA87phcmC/WIlsI1r3QKjOI2LkJQrdXG+S6IKtc1Bp8zGSc1Su/QnDLJi
krO/CsXIjHv0EUPKU081F7GLnx0Hf8YAXQtfovkEYsy1IF0P/wePl6qNCKlheezL
gvaDQ9G+spKyHvxJT+Yw1BeuRZDwsHlZ6uXTcZ/YL1Lxrx3dncIs3uuVt9DF0oa6
+AGw4zhLz+t0Nk4jXAKLKZ0LuIJjqSnZafJQi0zdYsoJ3CLhkm/ZtGyvuOyZPNjY
6HB+ayhE9WNoPUQDcBpnCBwQEYz325OMQhowhPpvbd4Gk3mSersiugd9UzBz6S70
/KYxfz1yeLyN3fij0NvYHM4Xy03zpUJ5I+gdC2yBexQgWOV0nlcM0VxK43G+KDwI
hS+77cON9Q+4lpIcqahSSUbOlGqZUZnyUnqH8C3xaMTuk+2teEQ=
=So3b
-----END PGP SIGNATURE-----
