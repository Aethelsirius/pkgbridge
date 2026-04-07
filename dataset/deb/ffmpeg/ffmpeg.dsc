-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: ffmpeg
Binary: ffmpeg, ffmpeg-doc, libavcodec58, libavcodec-extra58, libavcodec-extra, libavcodec-dev, libavdevice58, libavdevice-dev, libavfilter7, libavfilter-extra7, libavfilter-extra, libavfilter-dev, libavformat58, libavformat-dev, libavresample4, libavresample-dev, libavutil56, libavutil-dev, libpostproc55, libpostproc-dev, libswresample3, libswresample-dev, libswscale5, libswscale-dev
Architecture: any all
Version: 7:4.3.7-0+deb11u1
Maintainer: Debian Multimedia Maintainers <debian-multimedia@lists.debian.org>
Uploaders: Andreas Cadhalpun <Andreas.Cadhalpun@googlemail.com>, Alexander Strasser <eclipse7@gmx.net>, Reinhard Tartler <siretart@tauware.de>, Balint Reczey <balint@balintreczey.hu>, James Cowgill <jcowgill@debian.org>,
Homepage: https://ffmpeg.org/
Standards-Version: 4.5.1
Vcs-Browser: https://salsa.debian.org/multimedia-team/ffmpeg
Vcs-Git: https://salsa.debian.org/multimedia-team/ffmpeg.git
Testsuite: autopkgtest
Testsuite-Triggers: build-essential, pkg-config
Build-Depends: debhelper-compat (= 13), flite1-dev, frei0r-plugins-dev <!pkg.ffmpeg.stage1>, ladspa-sdk, libaom-dev, libaribb24-dev, libass-dev, libbluray-dev, libbs2b-dev, libbz2-dev, libcaca-dev, libcdio-paranoia-dev, libchromaprint-dev <!pkg.ffmpeg.stage1>, libcodec2-dev, libdav1d-dev, libdc1394-dev [linux-any], libdrm-dev [linux-any], libfontconfig-dev, libfreetype-dev | libfreetype6-dev, libfribidi-dev, libgl1-mesa-dev, libgme-dev, libgnutls28-dev | libgnutls-dev, libgsm1-dev, libiec61883-dev [linux-any], libavc1394-dev [linux-any], libjack-jackd2-dev, liblensfun-dev, liblilv-dev, liblzma-dev, libmfx-dev [amd64], libmp3lame-dev, libmysofa-dev, libopenal-dev, libomxil-bellagio-dev, libopencore-amrnb-dev, libopencore-amrwb-dev, libopenjp2-7-dev (>= 2.1), libopenmpt-dev, libopus-dev, libpocketsphinx-dev (>= 0.8+5prealpha+1-7~) [!alpha !hppa !ia64 !m68k !mipsel !mips64el !powerpc !ppc64 !s390x !sparc64], libpulse-dev, librabbitmq-dev, librubberband-dev, librsvg2-dev, libsctp-dev [linux-any], libsdl2-dev, libshine-dev (>= 3.0.0), libsnappy-dev, libsoxr-dev, libspeex-dev, libsrt-gnutls-dev, libssh-gcrypt-dev, libtesseract-dev, libtheora-dev, libtwolame-dev, libva-dev (>= 1.3) [!hurd-any], libvdpau-dev, libvidstab-dev, libvo-amrwbenc-dev, libvorbis-dev, libvpx-dev, libwavpack-dev, libwebp-dev, libx264-dev <!pkg.ffmpeg.stage1>, libx265-dev (>= 1.8), libxcb-shape0-dev, libxcb-shm0-dev, libxcb-xfixes0-dev, libxml2-dev, libxv-dev, libxvidcore-dev, libxvmc-dev, libzmq3-dev, libzvbi-dev, ocl-icd-opencl-dev | opencl-dev, pkg-config, texinfo, nasm, pkg-kde-tools, zlib1g-dev
Build-Depends-Indep: cleancss, doxygen, node-less, tree
Package-List:
 ffmpeg deb video optional arch=any
 ffmpeg-doc deb doc optional arch=all
 libavcodec-dev deb libdevel optional arch=any
 libavcodec-extra deb metapackages optional arch=any
 libavcodec-extra58 deb libs optional arch=any
 libavcodec58 deb libs optional arch=any
 libavdevice-dev deb libdevel optional arch=any
 libavdevice58 deb libs optional arch=any
 libavfilter-dev deb libdevel optional arch=any
 libavfilter-extra deb metapackages optional arch=any
 libavfilter-extra7 deb libs optional arch=any
 libavfilter7 deb libs optional arch=any
 libavformat-dev deb libdevel optional arch=any
 libavformat58 deb libs optional arch=any
 libavresample-dev deb libdevel optional arch=any
 libavresample4 deb libs optional arch=any
 libavutil-dev deb libdevel optional arch=any
 libavutil56 deb libs optional arch=any
 libpostproc-dev deb libdevel optional arch=any
 libpostproc55 deb libs optional arch=any
 libswresample-dev deb libdevel optional arch=any
 libswresample3 deb libs optional arch=any
 libswscale-dev deb libdevel optional arch=any
 libswscale5 deb libs optional arch=any
Checksums-Sha1:
 aadbdae3435a0cf381193d81e4cd8eb967a4c27e 9402808 ffmpeg_4.3.7.orig.tar.xz
 f42381e01574816d333cef46d90f194fb3264815 89032 ffmpeg_4.3.7-0+deb11u1.debian.tar.xz
Checksums-Sha256:
 177d074943251bec33e1f9bc5979378ff5771882482ba9b3aee2cb18dd400554 9402808 ffmpeg_4.3.7.orig.tar.xz
 f33601b3bcdd9c8a3c4dedcde85878227941aded48bf377182fb868563a8d286 89032 ffmpeg_4.3.7-0+deb11u1.debian.tar.xz
Files:
 a2345d0c315e394ea36d7ef9e3f4f610 9402808 ffmpeg_4.3.7.orig.tar.xz
 49c796228377f577f53bb6b47dd5cf92 89032 ffmpeg_4.3.7-0+deb11u1.debian.tar.xz

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEtuYvPRKsOElcDakFEMKTtsN8TjYFAmZ6zzMACgkQEMKTtsN8
TjZCYRAAi/1lqn5YAjxdC9LG7c+88OxxY5yRKhaG7P7oa4D6NJ3GxFutgasxv+tN
QfULpVoEie4hGqXnV+v3eRa9/8D+PU9r2MAAauIKEbjfr8u4TLSXkoWwjfysD5YW
xfeqDpdeMyozw0g9tV47RftUwII6iI9nrNNfeUF/RIMIvanl7ChNWbDPQfwfIk7A
ZE6v2p3ELmTdJlK/zuz78sdGMct+KqGXDOYroj+47NRIIt7Lya9ReaESdSeSuAif
vk7cdcogRq3F5EwgDGxmfRGJj8OdDMKyVF0puXNLU9MvmuUwIVE1SYGBC4jmTSJP
bRUuBNfXxbdIQ4VulcYzQwwzgUFmync8GuNMEKxZQbaBWrm5AW6FwoRuiUwzQEVf
zjo4eaQWINNcnPXxkppbs+2Gx7DISa1weaRmy7cAqQ1/Z4RtCN/uvdwGboip6zRD
t464j1L0baZhgaApnEz20zEhVrf8anlEWQTq4V1fTqAhIdJc1mhH8OesbEnNpha8
hYQ5NJucPIiZcwSxpsfzhSiBC0upSNC76BZlX/3L7a4LwJmjxPNNBYGAvmb/vpqs
rkvKE5QLCKB1xHZbnX5dljW4nsSIYYUxIH8KmCzZxmHAe2B9L9a37p1yKWTa07YZ
H6HxzRBhC5FdukNASnNdYzSyW6rwVjL3oruPFA+YN0auaLRz/yg=
=5THg
-----END PGP SIGNATURE-----
