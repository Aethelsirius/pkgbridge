-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA256

Format: 3.0 (quilt)
Source: evince
Binary: evince, evince-common, libevdocument3-4, libevview3-3, libevince-dev, gir1.2-evince-3.0
Architecture: any all
Version: 3.38.2-1
Maintainer: Debian GNOME Maintainers <pkg-gnome-maintainers@lists.alioth.debian.org>
Uploaders: Jeremy Bicha <jbicha@debian.org>, Laurent Bigonville <bigon@debian.org>
Homepage: https://wiki.gnome.org/Apps/Evince
Standards-Version: 4.5.1
Vcs-Browser: https://salsa.debian.org/gnome-team/evince
Vcs-Git: https://salsa.debian.org/gnome-team/evince.git
Testsuite: autopkgtest
Testsuite-Triggers: build-essential, dbus, xauth, xvfb
Build-Depends: adwaita-icon-theme, appstream, debhelper-compat (= 12), dh-apparmor, dh-sequence-gir, dh-sequence-gnome, dpkg-dev (>= 1.16.1), gnome-pkg-tools (>= 0.10), gobject-introspection (>= 1.0), gsettings-desktop-schemas-dev, gtk-doc-tools (>= 1.13), itstool, libarchive-dev (>= 3.2.0), libcairo2-dev (>= 1.10.0), libdjvulibre-dev (>= 3.5.22), libgail-3-dev (>= 3.0.2), libgdk-pixbuf-2.0-dev (>= 2.40) | libgdk-pixbuf2.0-dev (>= 2.40), libgdk-pixbuf2.0-doc, libgirepository1.0-dev (>= 1.0), libglib2.0-dev (>= 2.38), libglib2.0-doc, libgnome-desktop-3-dev, libgspell-1-dev (>= 1.6.0), libgstreamer-plugins-base1.0-dev, libgstreamer1.0-dev, libgtk-3-dev (>= 3.16.0), libgtk-3-doc, libgxps-dev (>= 0.2.1), libkpathsea-dev, libnautilus-extension-dev (>= 3.28), libpango1.0-doc, libpoppler-glib-dev (>= 0.33.0), libsecret-1-dev (>= 0.5), libsm-dev (>= 2:1.0.0), libspectre-dev (>= 0.2.0), libsynctex-dev, libtiff-dev, libx11-dev, libxml2-dev (>= 2.5.0), meson (>= 0.50), yelp-tools, zlib1g-dev
Package-List:
 evince deb gnome optional arch=any
 evince-common deb gnome optional arch=all
 gir1.2-evince-3.0 deb introspection optional arch=any
 libevdocument3-4 deb libs optional arch=any
 libevince-dev deb libdevel optional arch=any
 libevview3-3 deb libs optional arch=any
Checksums-Sha1:
 6fb18866c19aaa3ffb727ef656a2b1941ded17fa 2928540 evince_3.38.2.orig.tar.xz
 cac26ad89d0ef655b33f0afa30a0d01c141b569c 33096 evince_3.38.2-1.debian.tar.xz
Checksums-Sha256:
 27d419d5fed6305e074628edcfde0cb734fffda205d63cac323391c04903bd94 2928540 evince_3.38.2.orig.tar.xz
 3be29e84c37152457b4982c10df6da45d8f6f24b5ea2ddca3a0604880c6d02df 33096 evince_3.38.2-1.debian.tar.xz
Files:
 497863ba00e1b2906c846d6d6c90a8e7 2928540 evince_3.38.2.orig.tar.xz
 ba7ede3e0941f91544d5891d16a3b03d 33096 evince_3.38.2-1.debian.tar.xz
Dgit: e630e5d7ee6f66faeeba53bcda9ad2be0e6306b7 debian archive/debian/3.38.2-1 https://git.dgit.debian.org/evince

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEENuxaZEik9e95vv6Y4FrhR4+BTE8FAmAsYKQACgkQ4FrhR4+B
TE/KWw/9HOedoKHfbqI5J7sdZ0xd8cdfTZ0ekmEjR3OIzoTjcjz6Fl8lPOPtufyp
BLpefI3qPhLQImetp5HxQ5Riiw+fxxv6bgrbONY4rfz9kXaQkbDg/1B627nKVQWz
hFalZu6ISaGYLaZAcCHW6fZ6Br2jilTTNIbaOxovgvTa7soL0qCQxhFTzOP5MMlB
7JLFwsQM3AM9lYcP8clGv2WaeuAUL2JJ4UpZXP6LmN5hhN/Ar6yEeECvok/WnG0i
ezPBPZLgtAtpIhvAgkraS6NR/OnvWMqW5K9+Z8nRT+I/Eqz7UwY1AgG12VB2dqJw
3x7lO27+dFiYtSv9oWvUukoGPnQVDSZTYarOqARcfWStr44e+ft2KEX+Tb1hJyTJ
8xmrFm+sw0hzzYk18sgKLviXcCBXc6fp4yeL572gzGuaFVct6uqIlyaC7H77W72H
1o83ahu6tIqZzpeVrZnxF5nas97MMPKtGlj6azCEc7MPo17m0vVpBYQaz14D8fhE
xJuL/YqkMA3jhaKm4D5T3UZuZuNPtm9RYQgOke8buc8yfAbmFTl4nOnA4vF+kcDV
cq8hBcbmK5FmjFZjseWavSw5OR5oefQEFr2jofV1BYdfjrlKpCWaR3BUYOU3an0g
3lMCbEaNlJnyarxmeTqxYAQJwzkiLcGPRv4qO9cfzmPvJowTyao=
=yS9F
-----END PGP SIGNATURE-----
