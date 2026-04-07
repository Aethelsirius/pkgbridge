-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: thunderbird
Binary: thunderbird, thunderbird-l10n-all, thunderbird-l10n-af, thunderbird-l10n-ar, thunderbird-l10n-ast, thunderbird-l10n-be, thunderbird-l10n-bg, thunderbird-l10n-br, thunderbird-l10n-ca, thunderbird-l10n-cak, thunderbird-l10n-cs, thunderbird-l10n-cy, thunderbird-l10n-da, thunderbird-l10n-de, thunderbird-l10n-dsb, thunderbird-l10n-el, thunderbird-l10n-en-ca, thunderbird-l10n-en-gb, thunderbird-l10n-es-ar, thunderbird-l10n-es-es, thunderbird-l10n-et, thunderbird-l10n-eu, thunderbird-l10n-fi, thunderbird-l10n-fr, thunderbird-l10n-fy-nl, thunderbird-l10n-ga-ie, thunderbird-l10n-gd, thunderbird-l10n-gl, thunderbird-l10n-he, thunderbird-l10n-hr, thunderbird-l10n-hsb, thunderbird-l10n-hu, thunderbird-l10n-hy-am, thunderbird-l10n-id, thunderbird-l10n-is, thunderbird-l10n-it, thunderbird-l10n-ja, thunderbird-l10n-ka, thunderbird-l10n-kab, thunderbird-l10n-kk, thunderbird-l10n-ko, thunderbird-l10n-lv, thunderbird-l10n-lt, thunderbird-l10n-ms, thunderbird-l10n-nb-no,
 thunderbird-l10n-nl, thunderbird-l10n-nn-no, thunderbird-l10n-pa-in, thunderbird-l10n-pl, thunderbird-l10n-pt-br, thunderbird-l10n-pt-pt, thunderbird-l10n-rm, thunderbird-l10n-ro, thunderbird-l10n-ru, thunderbird-l10n-sk, thunderbird-l10n-sl, thunderbird-l10n-sq, thunderbird-l10n-sr, thunderbird-l10n-sv-se, thunderbird-l10n-th, thunderbird-l10n-tr, thunderbird-l10n-uk, thunderbird-l10n-uz, thunderbird-l10n-vi, thunderbird-l10n-zh-cn,
 thunderbird-l10n-zh-tw
Architecture: amd64 arm64 i386 mips64el ppc64el s390x ppc64 all
Version: 1:91.13.0-1~deb11u1
Maintainer: Carsten Schoenert <c.schoenert@t-online.de>
Uploaders:  Christoph Goehre <chris@sigxcpu.org>,
Homepage: https://www.thunderbird.net/
Standards-Version: 4.6.1
Vcs-Browser: https://salsa.debian.org/mozilla-team/thunderbird/commits/debian/bullseye/
Vcs-Git: https://salsa.debian.org/mozilla-team/thunderbird.git -b debian/bullseye
Testsuite: autopkgtest
Testsuite-Triggers: strace, xauth, xvfb
Build-Depends: autoconf2.13, bash-completion, bzip2, cargo (>= 0.47), cbindgen (>= 0.19), clang, debhelper-compat (= 13), dh-apparmor, dh-exec, dpkg (>= 1.16.18~), dpkg-dev (>= 1.16.18~), libasound2-dev [linux-any], libatk-adaptor, libbotan-2-dev (>= 2.8.0), libbz2-dev, libcairo2-dev (>= 1.10.2-1.1~), libclang-dev, libdbus-glib-1-dev (>= 0.60), libevent-dev (>= 1.4.1), libffi-dev, libfontconfig1-dev, libglib2.0-dev (>= 2.22.0), libgtk-3-dev (>= 3.4), libjson-c-dev (>= 0.11), libhunspell-dev (>= 1.5.1~), libidl-dev (>= 0.8.0), libiw-dev [linux-any], libnotify-dev, libpng-dev, libpulse-dev, libreadline-dev, librust-toml-dev, libstartup-notification0-dev, libvpx-dev (>= 1.8.0), libx11-dev, libx11-xcb-dev, libxau-dev, libxft-dev, libxt-dev, llvm-dev, mesa-common-dev, nasm, nodejs (>= 10.19.0), python3, rustc-mozilla (>= 1.51), unzip, yasm (>= 1.1), zip, zlib1g-dev
Package-List:
 thunderbird deb mail optional arch=amd64,arm64,i386,mips64el,ppc64el,s390x,ppc64
 thunderbird-l10n-af deb localization optional arch=all
 thunderbird-l10n-all deb metapackages optional arch=all
 thunderbird-l10n-ar deb localization optional arch=all
 thunderbird-l10n-ast deb localization optional arch=all
 thunderbird-l10n-be deb localization optional arch=all
 thunderbird-l10n-bg deb localization optional arch=all
 thunderbird-l10n-br deb localization optional arch=all
 thunderbird-l10n-ca deb localization optional arch=all
 thunderbird-l10n-cak deb localization optional arch=all
 thunderbird-l10n-cs deb localization optional arch=all
 thunderbird-l10n-cy deb localization optional arch=all
 thunderbird-l10n-da deb localization optional arch=all
 thunderbird-l10n-de deb localization optional arch=all
 thunderbird-l10n-dsb deb localization optional arch=all
 thunderbird-l10n-el deb localization optional arch=all
 thunderbird-l10n-en-ca deb localization optional arch=all
 thunderbird-l10n-en-gb deb localization optional arch=all
 thunderbird-l10n-es-ar deb localization optional arch=all
 thunderbird-l10n-es-es deb localization optional arch=all
 thunderbird-l10n-et deb localization optional arch=all
 thunderbird-l10n-eu deb localization optional arch=all
 thunderbird-l10n-fi deb localization optional arch=all
 thunderbird-l10n-fr deb localization optional arch=all
 thunderbird-l10n-fy-nl deb localization optional arch=all
 thunderbird-l10n-ga-ie deb localization optional arch=all
 thunderbird-l10n-gd deb localization optional arch=all
 thunderbird-l10n-gl deb localization optional arch=all
 thunderbird-l10n-he deb localization optional arch=all
 thunderbird-l10n-hr deb localization optional arch=all
 thunderbird-l10n-hsb deb localization optional arch=all
 thunderbird-l10n-hu deb localization optional arch=all
 thunderbird-l10n-hy-am deb localization optional arch=all
 thunderbird-l10n-id deb localization optional arch=all
 thunderbird-l10n-is deb localization optional arch=all
 thunderbird-l10n-it deb localization optional arch=all
 thunderbird-l10n-ja deb localization optional arch=all
 thunderbird-l10n-ka deb localization optional arch=all
 thunderbird-l10n-kab deb localization optional arch=all
 thunderbird-l10n-kk deb localization optional arch=all
 thunderbird-l10n-ko deb localization optional arch=all
 thunderbird-l10n-lt deb localization optional arch=all
 thunderbird-l10n-lv deb localization optional arch=all
 thunderbird-l10n-ms deb localization optional arch=all
 thunderbird-l10n-nb-no deb localization optional arch=all
 thunderbird-l10n-nl deb localization optional arch=all
 thunderbird-l10n-nn-no deb localization optional arch=all
 thunderbird-l10n-pa-in deb localization optional arch=all
 thunderbird-l10n-pl deb localization optional arch=all
 thunderbird-l10n-pt-br deb localization optional arch=all
 thunderbird-l10n-pt-pt deb localization optional arch=all
 thunderbird-l10n-rm deb localization optional arch=all
 thunderbird-l10n-ro deb localization optional arch=all
 thunderbird-l10n-ru deb localization optional arch=all
 thunderbird-l10n-sk deb localization optional arch=all
 thunderbird-l10n-sl deb localization optional arch=all
 thunderbird-l10n-sq deb localization optional arch=all
 thunderbird-l10n-sr deb localization optional arch=all
 thunderbird-l10n-sv-se deb localization optional arch=all
 thunderbird-l10n-th deb localization optional arch=all
 thunderbird-l10n-tr deb localization optional arch=all
 thunderbird-l10n-uk deb localization optional arch=all
 thunderbird-l10n-uz deb localization optional arch=all
 thunderbird-l10n-vi deb localization optional arch=all
 thunderbird-l10n-zh-cn deb localization optional arch=all
 thunderbird-l10n-zh-tw deb localization optional arch=all
Checksums-Sha1:
 c4bca161e4e29b168a16fe22d686899d32a1f8f3 12305260 thunderbird_91.13.0.orig-thunderbird-l10n.tar.xz
 f817be24aeafe813dc04e793649eeede16806c38 422053248 thunderbird_91.13.0.orig.tar.xz
 9bba032807e5f121243a6f73f67f72648010dd1a 546784 thunderbird_91.13.0-1~deb11u1.debian.tar.xz
Checksums-Sha256:
 d6a0b8ebe95a7bb4bf640d2a92e1037ba88842233723ae58d68da54a6413ffbb 12305260 thunderbird_91.13.0.orig-thunderbird-l10n.tar.xz
 e612201575106fc4744dcf055a9a548b8a9d5140a7df9b619d87cefbc70ba2bc 422053248 thunderbird_91.13.0.orig.tar.xz
 b3d50bab9972993f5fe42228151e449c7e5b19e8c20f20b3a85179e51bae9353 546784 thunderbird_91.13.0-1~deb11u1.debian.tar.xz
Files:
 edf9fd65e14375281be5286a74c559e5 12305260 thunderbird_91.13.0.orig-thunderbird-l10n.tar.xz
 05745e0b61ea2c6624d46b662324ada7 422053248 thunderbird_91.13.0.orig.tar.xz
 4a64ea763b54a380212d9393e34bf2ff 546784 thunderbird_91.13.0-1~deb11u1.debian.tar.xz

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEtw38bxNP7PwBHmKqgwFgFCUdHbAFAmMMWeIACgkQgwFgFCUd
HbAY3g/+PWXxqGjeqg8rInOiQcXPfCcyFYOrgpccRVbxETNc+xRQP5oT5/vKfN7G
ibH3ZiwJlfaSFQpW3XBG9oWPvO82yAxU5arVXBlyA8B+VKpgb0nMzhB5mNeSqxFi
kEujgL5hYmO8W0xIz2uT9BFHEe1rv6vMMKbK+QbynbOqnNq59kdMnDLysFJ4hezV
Gt3vcqeRoLpXhvWFpxQ44bhJnKAHhCRxlEabmwrh8xHD21aR8+zvH2lj2mnxqZoC
ucdID//S83CG5V+UwEXsMUvV3vJ9pJc7DdFfh8tshfMznZF+olcUCaWfeKOyBqDD
Plsy8a/IhW3cLyDidrPoAPOhL9ao6UVn63YTHKGi0ky6Qabu0J1G03Hhhd9CdFMG
KaGUl0IMu7BtX9wWdoNJYTHD3YQAF+/FnAlo3MXAt6CLnyJ0IGtYtUNk44RtRUZp
YxAxMDvKqDxOcstbCU0MirvHUNIGEx5ncUauQ/ExsfsKv3FAUKb5K/k+4KjYeSUw
ckRtGngeP4Anr1z+tmpwCDpi+W9ETEL15Cl9cIe+ThxpdDIvqGihmU6BMl++u7tR
qv3hG93KEQL6w3YtYGbC/0r0/pTvnJn9c7oZbQHrMnTGNzBGI6LabofK0wHyPjpY
Ap0H7MEjYKP1waW8iorDxOUq/xM7O7rwffULP3K+UecQWbXbWH0=
=nHi6
-----END PGP SIGNATURE-----
