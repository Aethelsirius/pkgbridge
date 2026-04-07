-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: gimp
Binary: gimp, gimp-data, libgimp2.0, libgimp2.0-dev, libgimp2.0-doc
Architecture: any all
Version: 2.10.22-4+deb11u2
Maintainer: Debian GNOME Maintainers <pkg-gnome-maintainers@lists.alioth.debian.org>
Uploaders: Iain Lane <laney@debian.org>, Jeremy Bicha <jbicha@debian.org>, Laurent Bigonville <bigon@debian.org>, Ari Pollak <ari@debian.org>
Homepage: https://www.gimp.org/
Standards-Version: 4.3.0
Vcs-Browser: https://salsa.debian.org/gnome-team/gimp
Vcs-Git: https://salsa.debian.org/gnome-team/gimp.git
Testsuite: autopkgtest
Testsuite-Triggers: build-essential, xauth, xvfb
Build-Depends: debhelper-compat (= 13), desktop-file-utils <!nocheck>, dh-sequence-gnome, gegl (>= 0.4.26), gettext, glib-networking, gtk-doc-tools (>= 1.0), intltool (>= 0.40.1), iso-codes, libaa1-dev, libasound2-dev (>= 1.0.0) [linux-any], libatk1.0-dev (>= 2.2.0), libbabl-dev (>= 0.1.78), libbz2-dev, libcairo2-dev (>= 1.12.2), libcurl4-gnutls-dev (>= 7.15.1), libexif-dev (>= 0.6.15), libfreetype6-dev (>= 2.2), libfontconfig1-dev (>= 2.12.4), libgegl-dev (>= 0.4.26), libgexiv2-dev (>= 0.10.6), libglib2.0-dev (>= 2.56.2), libglib2.0-doc, libgtk2.0-dev (>= 2.24.10), libgtk2.0-doc, libgdk-pixbuf-2.0-dev (>= 2.30.8) | libgdk-pixbuf2.0-dev (>= 2.30.8), libgdk-pixbuf2.0-doc, libgs-dev, libgudev-1.0-dev (>= 167) [linux-any], libheif-dev (>= 1.3.2), libice-dev, libjpeg-dev, liblcms2-dev (>= 2.9), libmng-dev, libmypaint-dev (>= 1.4.0), libopenexr-dev (>= 1.6.1), libopenjp2-7-dev (>= 2.1.0), libpango1.0-dev (>= 1.29.4), libpng-dev (>= 1.6.25), libpoppler-glib-dev (>= 0.44.0), librsvg2-dev (>= 2.14.0), libsm-dev, libtiff-dev, libwebp-dev (>= 0.6.0), libwmf-dev (>= 0.2.8), libx11-dev, libxcursor-dev, libxmu-dev, libxpm-dev, libxt-dev, zlib1g-dev, mypaint-brushes, patchutils, xsltproc
Package-List:
 gimp deb graphics optional arch=any
 gimp-data deb graphics optional arch=all
 libgimp2.0 deb libs optional arch=any
 libgimp2.0-dev deb libdevel optional arch=any
 libgimp2.0-doc deb doc optional arch=all
Checksums-Sha1:
 da1687341e846fef784485511809da2988cb8200 33152226 gimp_2.10.22.orig.tar.bz2
 a4c93cedf3e9671159eb2aeb2ff2b6b1041d8f29 61464 gimp_2.10.22-4+deb11u2.debian.tar.xz
Checksums-Sha256:
 2db84b57f3778d80b3466d7c21a21d22e315c7b062de2883cbaaeda9a0f618bb 33152226 gimp_2.10.22.orig.tar.bz2
 e966ddc89013efdd64f317aca558b42d63f0c98e6f83b4cf06e6be378568fe95 61464 gimp_2.10.22-4+deb11u2.debian.tar.xz
Files:
 9d559ba6f039da033754f1d62a91cc39 33152226 gimp_2.10.22.orig.tar.bz2
 e729195b5df88cc3232e867c3c37c234 61464 gimp_2.10.22-4+deb11u2.debian.tar.xz

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEOvp1f6xuoR0v9F3wiNJCh6LYmLEFAmVrUbQACgkQiNJCh6LY
mLFaPBAAlExNHBg4o12t6GR93lnKpgL3fEZW2bXqI4KQPsXBII0O83i0FRGCxhwz
lTAntuuDjxW1TsyQqTOfC4J+U8XXhZXTTjk8eelIsuFjaEjUKm/9BJK3TOm4Uqt+
QkaZVl74nU3EjebXdM5AA1m5CEUnX3vw++xphJ+GKiAt7Jr1IQh+bnWm6eZFFk/+
sZ5lLpLpj/xGLD4o10BzowiSng5Wcn86PP1n/HGxgG3xDv8q95t/MULZhDBrCKVw
iPQYxJerjbuiejuUUrtlnAOU4OqZbskTUcz7ZeHgsr2XbTrbmmtcNl1cRPO1/lOe
yqh2RDYp9AJYBBmjgHs8g0PPdCnEK14vImRdBo9VIURpXzh6W1+X9/bJIem9lvKU
Isdix7SkVNbleeHGaEr45yPTUvCPscZTCGIKnj5n38/g5k8U52B7jMnxGKdXte3t
vShJ3OCU/XuxsBBPs2jvopGpYGuBmnMb6MOqkYoeWOv8X2FbVg0gq9fpPA1GIJXG
Hwh/tC4VZS8v/5dbtYl1GYe7w0mUcVTc7twRwLXqPM5Q+NJ2OlbPeDp7cAGDqwSx
b4/N5GG38T4tc8R5p87Q6w4eiJImLKzZ35FaeERXKsDyScU0cL2bTmUTY/E1B1Tk
gnS9VkXsJveG7Fsqxx37HHYHW58D5Bluq/oKyMH/8vJ+e+bk7Mg=
=dw07
-----END PGP SIGNATURE-----
