-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: rust-alacritty
Binary: alacritty
Architecture: any
Version: 0.11.0-4
Maintainer: Debian Rust Maintainers <pkg-rust-maintainers@alioth-lists.debian.net>
Uploaders:  James McCoy <jamessan@debian.org>
Homepage: https://github.com/alacritty/alacritty
Standards-Version: 4.6.1
Vcs-Browser: https://salsa.debian.org/rust-team/debcargo-conf/tree/master/src/alacritty
Vcs-Git: https://salsa.debian.org/rust-team/debcargo-conf.git [src/alacritty]
Build-Depends: debhelper (>= 13), dh-cargo (>= 25), cargo:native, rustc:native, libstd-rust-dev, librust-alacritty-config-0.1+default-dev, librust-alacritty-config-derive-0.2+default-dev, librust-alacritty-terminal-0.17-dev, librust-bitflags-1+default-dev, librust-clap-3+default-dev, librust-clap-3+derive-dev, librust-clap-3+env-dev, librust-copypasta-0.8+wayland-dev (>= 0.8.1-~~), librust-copypasta-0.8+x11-dev (>= 0.8.1-~~), librust-copypasta-0.8-dev (>= 0.8.1-~~), librust-crossfont-0.5+default-dev, librust-crossfont-0.5+force-system-fontconfig-dev, librust-dirs-4+default-dev, librust-fnv-1+default-dev, librust-gl-generator-0.14+default-dev, librust-glutin-0.29+serde-dev (>= 0.29.1-~~), librust-glutin-0.29+wayland-csd-adwaita-dev (>= 0.29.1-~~), librust-glutin-0.29+wayland-dev (>= 0.29.1-~~), librust-glutin-0.29+wayland-dlopen-dev (>= 0.29.1-~~), librust-glutin-0.29+x11-dev (>= 0.29.1-~~), librust-libc-0.2+default-dev, librust-log-0.4+default-dev, librust-log-0.4+serde-dev, librust-log-0.4+std-dev, librust-notify-5+default-dev, librust-once-cell-1+default-dev (>= 1.12-~~), librust-parking-lot-0.12+default-dev, librust-png-0.17-dev (>= 0.17.5-~~), librust-serde-1+default-dev, librust-serde-1+derive-dev, librust-serde-json-1+default-dev, librust-serde-yaml-0.8+default-dev, librust-unicode-width-0.1+default-dev, librust-wayland-client-0.29+default-dev, librust-wayland-client-0.29+dlopen-dev, librust-x11-dl-2+default-dev, librust-xdg-2+default-dev (>= 2.4.0-~~), dh-sequence-bash-completion, fish-common, pkg-config
Package-List:
 alacritty deb x11 optional arch=any
Checksums-Sha1:
 24a0661c09ee3d15ec23e0b2fca8109ccc0c938e 996058 rust-alacritty_0.11.0.orig.tar.gz
 3d76897216074c392277f31c2d2a6b2450ec0477 7652 rust-alacritty_0.11.0-4.debian.tar.xz
Checksums-Sha256:
 76bf343c3eb565a8613fbc30457b34ec350e30094d13dfd54b3f015b1586fb6d 996058 rust-alacritty_0.11.0.orig.tar.gz
 d9bae7ca161a62cedcd042caeed308aff43405b52b99d4b2fc15fa76fd9d9d31 7652 rust-alacritty_0.11.0-4.debian.tar.xz
Files:
 6327b36946c0284aabf521d1202a8e98 996058 rust-alacritty_0.11.0.orig.tar.gz
 ede1fb08c620847f2fc4abdfb31435e0 7652 rust-alacritty_0.11.0-4.debian.tar.xz

-----BEGIN PGP SIGNATURE-----

iQKTBAEBCgB9FiEEkb+/TWlWvV33ty0j3+aRrjMbo9sFAmPbtGtfFIAAAAAALgAo
aXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5maWZ0aGhvcnNlbWFuLm5ldDkx
QkZCRjRENjk1NkJENURGN0I3MkQyM0RGRTY5MUFFMzMxQkEzREIACgkQ3+aRrjMb
o9tf3xAAm0faaU1/OJP5PWRocWvICBx+CrH2XbEZCM7EVmFqOyNOms8FeCkYBu61
pkx2E9mz/Im3r+gOpqTG/NKTTkM1nMwtqO4SK0c+7rZCkzmtyBA/WZFSHnepoIon
fFyFi6lmrk3DFqeBS4rRHBI2HKD/APmOorSU4w3+oHXxaZswK/1mVQY2XdKQfGKQ
mRV7bi5rwLtfi4PCDwP7ou3TPT3R8vCZWqrI2nzvs3X1i9EAQ/4/U31FpZHIFCOg
4uCnBPkPf0dIjkp64T1mRrWBTeag0t4dZlIAvZZkDCjSSf2VH8Cyd9pYVDvG3Svv
5hQmwuBPNQRld09c2E12+rUNGYc1PXXCIQNnA3qf7irXZgqWdsNmTgg5ekC6DO2i
G6wrglVahTOvcOcOaTRocmqNk9dCGwR5wLq4CWI8oa2r8bmrKqaV28RO8CMXI8Rf
x8x+TbdWxJ9KN5+9T8ySYBkrcZ/RKmKgWYfkMtv7QDBqA0mRDdi9/8YMkdPrDcpx
4LqRQZcBInPhQdDY0+GDfFvyfUxUV3ZFXJ4iLw8me4vOIq6NK5vWP8atknmAAt5R
Ldve5/E0KI0DZ7GpztkyiTeJMxLhHTJl92vRm1/ObJM4YEeNtqiBebUyNdBDl6Jo
a3YJ7M1tlykTqK+/wC90t2U0dAngNJLAuoljNARD/pqbN4f0DVg=
=s0R2
-----END PGP SIGNATURE-----
