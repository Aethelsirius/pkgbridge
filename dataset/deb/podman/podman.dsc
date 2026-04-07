-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: podman
Binary: podman, podman-docker, podman-remote
Architecture: any
Version: 5.4.2+ds1-2
Maintainer: Debian Go Packaging Team <pkg-go-maintainers@lists.alioth.debian.org>
Uploaders: Dmitry Smirnov <onlyjob@debian.org>, Reinhard Tartler <siretart@tauware.de>, Faidon Liambotis <paravoid@debian.org>
Homepage: https://github.com/containers/podman
Standards-Version: 4.7.0
Vcs-Browser: https://salsa.debian.org/go-team/packages/podman
Vcs-Git: https://salsa.debian.org/go-team/packages/podman.git
Testsuite: autopkgtest
Testsuite-Triggers: @builddeps@, @recommends@, aardvark-dns, apache2-utils, bats, build-essential, ca-certificates, catatonit, containernetworking-plugins, containers-storage, curl, dbus-user-session, file, ginkgo, git, gnupg2, golang-go, iproute2, iptables, jq, libsystemd-dev, ncat, netavark, passt, python3-yaml, skopeo, slirp4netns, socat, uidmap, xfsprogs
Build-Depends: bash-completion, conmon, debhelper-compat (= 13), dh-golang, go-md2man, golang-dbus-dev, golang-github-buger-goterm-dev, golang-github-checkpoint-restore-checkpointctl-dev (>> 1.3), golang-github-checkpoint-restore-go-criu-dev (>> 7.2), golang-github-containers-buildah-dev (>= 1.39.3), golang-github-containers-common-dev (>= 0.62.2), golang-github-containers-conmon-dev, golang-github-containers-gvisor-tap-vsocks-dev (>= 0.7.4), golang-github-containers-image-dev (>= 5.34.2), golang-github-containers-ocicrypt-dev, golang-github-containers-psgo-dev, golang-github-containers-storage-dev (>= 1.57.2), golang-github-coreos-bbolt-dev, golang-github-coreos-go-systemd-dev, golang-github-coreos-stream-metadata-go-dev, golang-github-crc-org-crc-dev, golang-github-cyphar-filepath-securejoin-dev, golang-github-digitalocean-go-qemu-dev, golang-github-docker-docker-dev (>> 26.1), golang-github-docker-go-connections-dev, golang-github-docker-go-plugins-helpers-dev, golang-github-docker-go-units-dev, golang-github-fullsailor-pkcs7-dev, golang-github-go-logr-logr-dev, golang-github-google-shlex-dev, golang-github-google-uuid-dev, golang-github-gorilla-schema-dev, golang-github-hashicorp-go-multierror-dev, golang-github-json-iterator-go-dev, golang-github-kevinburke-ssh-config-dev, golang-github-mattn-go-sqlite3-dev, golang-github-mdlayher-vsock-dev, golang-github-moby-term-dev, golang-github-nxadm-tail-dev, golang-github-onsi-ginkgo-v2-dev, golang-github-opencontainers-go-digest-dev, golang-github-opencontainers-image-spec-dev (>= 1.1.0), golang-github-opencontainers-runc-dev (>= 1.1.12+ds1-4), golang-github-opencontainers-runtime-tools-dev (>= 0.9.0+dfsg-3~), golang-github-opencontainers-selinux-dev (>= 1.11~), golang-github-rootless-containers-rootlesskit-dev (>> 2), golang-github-shirou-gopsutil-dev, golang-github-vbauerster-mpb-dev (>= 8), golang-github-vishvananda-netlink-dev, golang-go, golang-gopkg-inf.v0-dev, golang-gopkg-yaml.v3-dev, golang-k8s-sigs-yaml-dev, golang-toml-dev, libapparmor-dev, libbtrfs-dev, libdevmapper-dev, libglib2.0-dev, libsubid-dev
Package-List:
 podman deb admin optional arch=any
 podman-docker deb admin optional arch=any
 podman-remote deb admin optional arch=any
Checksums-Sha1:
 5ec8f484e755e3036511e848191776070e780c88 2964924 podman_5.4.2+ds1.orig.tar.xz
 e1061ee1f6ed1c438fd067580d8b53db2c7967a3 28632 podman_5.4.2+ds1-2.debian.tar.xz
Checksums-Sha256:
 c0ea13984109bee230723361ace7f8954d3c1db350c0280bf0798ab55d69e46a 2964924 podman_5.4.2+ds1.orig.tar.xz
 5e19d4f7a5f58f5ce4ab8e48b7c66640b0978d2b02ee37ecc45851dec961bae8 28632 podman_5.4.2+ds1-2.debian.tar.xz
Files:
 5ab678c685ce9748a92052bf29797476 2964924 podman_5.4.2+ds1.orig.tar.xz
 8804ff513f36f84047b4b916d7f0dfb9 28632 podman_5.4.2+ds1-2.debian.tar.xz
Go-Import-Path: github.com/containers/podman

-----BEGIN PGP SIGNATURE-----

iQJGBAEBCgAwFiEE1Bp60H32xfynSJ8cKe7i1uz0QvkFAmhsyOESHGdpYm1hdEBk
ZWJpYW4ub3JnAAoJECnu4tbs9EL5RDcP/2CaiaP/KS8j2ih3nfaqycm7Bk9KFI5q
rG06Zc6CZepVAx57ql7I+cK/64a8aQJVLXT3wQtL3C153XrTnDB+NJ98iL6VyyX9
4ns8EFKdTxvU9FX2JOIwV3zppxRi0ItbYX1IAtyYEmIbtELZ/rxGHmRF2z9n8ZXW
y+8ACLgJYuNK+DfZnkFrTa7AI4niLqcW2b0XZ6YH62LBEV+XOd97tADhqwSnV1gQ
gXYW86jpLwl0eBPoot43geIzynUzbDOvlymuJpq0zKqadD864nvHI3NDatIKvHNj
1EV4qalot/u6j+cUfIt3BKhKjCDgISG5mQFuTBYF5LrhrkLb1fZ0Lzjk+IFMt4tc
FZj7aX3X/FyJ/B7keuEOoa/AFHWajkZYW6rP+k5vswGdS1l7OYmhRJ4xez2WwJOr
+D8b6nVr52vIUtg6FQx7q8UL6BC0upwJdEHMz+rIQbT1riNhPrIZSKKOJQgIUufS
kYk7pQSph6Yghr2aMXeNkdKdzWeSMKVOOqwzKncFnwkH9KYDmCH5f9DKXEXbsuN2
EUuShfDP2cociC+CKJ1PWvNRTB4YbiJWpQgcdufTwvkqcnVG4zoLNNtRp4xi9wvO
qTMijJ2FYXANeb2hSYEcVHYHDf3EML64k2fooWSkkh+xacnkGUdMnsahYkhu7dQj
fQfxNI4uaEdo
=5BZJ
-----END PGP SIGNATURE-----
