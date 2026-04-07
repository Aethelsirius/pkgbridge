-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA256

Format: 3.0 (quilt)
Source: rclone
Binary: golang-github-rclone-rclone-dev, rclone
Architecture: any all
Version: 1.53.3-1
Maintainer: Debian Go Packaging Team <team+pkg-go@tracker.debian.org>
Uploaders: Dr. Tobias Quathamer <toddy@debian.org>
Homepage: https://github.com/rclone/rclone
Standards-Version: 4.5.1
Vcs-Browser: https://salsa.debian.org/go-team/packages/rclone
Vcs-Git: https://salsa.debian.org/go-team/packages/rclone.git
Build-Depends: bash-completion, debhelper-compat (= 13), dh-golang, fuse, golang-any, golang-bazil-fuse-dev, golang-github-a8m-tree-dev, golang-github-aalpar-deheap-dev (>= 0.0~git20200318.9a0c288), golang-github-abbot-go-http-auth-dev (>= 0.4.0), golang-github-anacrolix-dms-dev (>= 1.1.0), golang-github-atotto-clipboard-dev (>= 0.1.2), golang-github-aws-aws-sdk-go-dev (>= 1.32.11), golang-github-azure-azure-pipeline-go-dev (>= 0.2.2), golang-github-azure-azure-storage-blob-go-dev (>= 0.10.0), golang-github-coreos-bbolt-dev (>= 1.3.5), golang-github-coreos-go-semver-dev (>= 0.3.0), golang-github-djherbis-times-dev, golang-github-dropbox-dropbox-sdk-go-unofficial-dev (>= 5.4.0), golang-github-google-uuid-dev, golang-github-hanwen-go-fuse-dev (>= 2.0.3), golang-github-jlaffaye-ftp-dev (>= 0.0~20200721.13949d3), golang-github-jzelinskie-whirlpool-dev, golang-github-klauspost-compress-dev (>= 1.10.11), golang-github-koofr-go-httpclient-dev, golang-github-koofr-go-koofrclient-dev, golang-github-mattn-go-colorable-dev (>= 0.1.7), golang-github-ncw-go-acd-dev, golang-github-ncw-swift-dev (>= 1.0.52), golang-github-nsf-termbox-go-dev, golang-github-okzk-sdnotify-dev, golang-github-patrickmn-go-cache-dev, golang-github-pkg-errors-dev, golang-github-putdotio-go-putio-dev, golang-github-rfjakob-eme-dev (>= 1.1.1), golang-github-sevlyar-go-daemon-dev (>= 0.1.5), golang-github-skratchdot-open-golang-dev, golang-github-spf13-cobra-dev (>= 1.0.0), golang-github-spf13-pflag-dev (>= 1.0.5), golang-github-stretchr-testify-dev (>= 1.6.1), golang-github-unknwon-goconfig-dev, golang-github-xanzy-ssh-agent-dev (>= 0.2.1), golang-github-youmark-pkcs8-dev, golang-golang-x-crypto-dev, golang-golang-x-net-dev, golang-golang-x-oauth2-google-dev, golang-golang-x-sys-dev, golang-golang-x-text-dev (>= 0.3.3), golang-golang-x-time-dev, golang-google-api-dev (>= 0.28.0), pandoc, python3
Package-List:
 golang-github-rclone-rclone-dev deb golang optional arch=all
 rclone deb net optional arch=any
Checksums-Sha1:
 31349b13050ef4c9b6ae93872ee0ea4cdd0130ca 14714224 rclone_1.53.3.orig.tar.gz
 b77ed202c76d36d156d68c490b78bf6c84be4496 20328 rclone_1.53.3-1.debian.tar.xz
Checksums-Sha256:
 46fb317057ada21add1fa683a004e1ad5b2a1523c381f59b40ed1b18f2856ad0 14714224 rclone_1.53.3.orig.tar.gz
 ef67daea0e88a7ac2a09fe751fe6958a60406e1eb525f887fd8b37f61846892a 20328 rclone_1.53.3-1.debian.tar.xz
Files:
 9de3e061778554095c145bbc08c55eec 14714224 rclone_1.53.3.orig.tar.gz
 86e89f9b82f826864de2e389e164daf5 20328 rclone_1.53.3-1.debian.tar.xz
Go-Import-Path: github.com/rclone/rclone

-----BEGIN PGP SIGNATURE-----

iIYEARYIAC4WIQTiXc95jUQrjt9HgU3EhUo4GOCwFgUCX7/0uBAcemhzakBkZWJp
YW4ub3JnAAoJEMSFSjgY4LAWfGEA/jJWfaqaC099zqzsfF28NbQ2p7z7qGR1vDpg
PGs9LH6FAPkBTFewT57aPnc5Huo1ScBqX7f6aY5/vJxtmqmLOBWPBA==
=koki
-----END PGP SIGNATURE-----
