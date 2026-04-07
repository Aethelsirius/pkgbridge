-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA256

Format: 3.0 (quilt)
Source: gh
Binary: gh
Architecture: any
Version: 2.23.0+dfsg1-1
Maintainer: Debian Go Packaging Team <team+pkg-go@tracker.debian.org>
Uploaders: Anthony Fok <foka@debian.org>
Homepage: https://cli.github.com/
Standards-Version: 4.6.2
Vcs-Browser: https://salsa.debian.org/go-team/packages/gh
Vcs-Git: https://salsa.debian.org/go-team/packages/gh.git
Testsuite: autopkgtest-pkg-go
Build-Depends: debhelper-compat (= 13), dh-sequence-bash-completion, dh-sequence-golang, git, golang-any (>= 2:1.19~), golang-github-alecaivazis-survey-dev (>= 2.3.6), golang-github-briandowns-spinner-dev (>= 1.18.1), golang-github-cenkalti-backoff-dev (>= 4.1.3), golang-github-charmbracelet-lipgloss-dev (>= 0.5.0), golang-github-cli-go-gh-dev (>= 1.0.0), golang-github-cli-oauth-dev (>= 1.0.1), golang-github-cli-safeexec-dev (>= 1.0.1), golang-github-cpuguy83-go-md2man-v2-dev (>= 2.0.2), golang-github-creack-pty-dev (>= 1.1.18), golang-github-gabriel-vasile-mimetype-dev (>= 1.4.1), golang-github-gdamore-tcell.v2-dev (>= 2.5.4), golang-github-google-go-cmp-dev (>= 0.5.9), golang-github-google-shlex-dev (>= 0.0~git20191202.e7afc7f), golang-github-gorilla-websocket-dev (>= 1.4.2), golang-github-hashicorp-go-multierror-dev (>= 1.1.0), golang-github-hashicorp-go-version-dev (>= 1.3.0), golang-github-joho-godotenv-dev (>= 1.5.1), golang-github-kballard-go-shellquote-dev (>= 0.0~git20180428.95032a8), golang-github-makenowjust-heredoc-dev (>= 1.0.0), golang-github-mattn-go-colorable-dev (>= 0.1.13), golang-github-mattn-go-isatty-dev (>= 0.0.17), golang-github-mgutz-ansi-dev (>= 0.0~git20200706.d51e80e), golang-github-muhammadmuzzammil1998-jsonc-dev (>= 0.0~git20201229.615b091), golang-github-opentracing-opentracing-go-dev (>= 1.1.0), golang-github-rivo-tview-dev (>= 0.0~git20221029.c4a7e50), golang-github-shurcool-githubv4-dev (>= 0.0~git20220520.0b4e329), golang-github-sourcegraph-jsonrpc2-dev (>= 0.1.0), golang-github-spf13-cobra-dev (>= 1.6.1), golang-github-spf13-pflag-dev (>= 1.0.5), golang-github-stretchr-testify-dev (>= 1.7.5), golang-golang-x-crypto-dev (>= 1:0.0~git20210921.089bfa5), golang-golang-x-sync-dev (>= 0.1.0), golang-golang-x-term-dev (>= 0.0~git20210927.03fcf44), golang-golang-x-text-dev (>= 0.5.0), golang-google-genproto-dev, golang-google-protobuf-dev (>= 1.27.1), golang-gopkg-yaml.v3-dev (>= 3.0.1), openssh-client
Package-List:
 gh deb utils optional arch=any
Checksums-Sha1:
 6064f6abb4e6ecce75a45e33596cc5f7f41438a0 480692 gh_2.23.0+dfsg1.orig.tar.xz
 fa7a5c60c8fb9b5ccb92ddaa24375aad74bea3ba 1900380 gh_2.23.0+dfsg1-1.debian.tar.xz
Checksums-Sha256:
 58ec75a04c2ca708558f7f093b2251da2cbb523e01ee789f95abb530c14a2d2a 480692 gh_2.23.0+dfsg1.orig.tar.xz
 91beac5f8afbc7f9e605da3e3dfb83f5776eef6601644921a40b2a64384e94a3 1900380 gh_2.23.0+dfsg1-1.debian.tar.xz
Files:
 93ce0b0abe68aafa2ebf8b4b31fc3273 480692 gh_2.23.0+dfsg1.orig.tar.xz
 c8331d42fd36c67932d85afc7bf24d00 1900380 gh_2.23.0+dfsg1-1.debian.tar.xz
Go-Import-Path: github.com/cli/cli/v2

-----BEGIN PGP SIGNATURE-----

iQJEBAEBCAAuFiEEFCQhsZrUqVmW+VBy6iUAtBLFms8FAmP9CkgQHGZva2FAZGVi
aWFuLm9yZwAKCRDqJQC0EsWaz8iQEACGcPRfke0PiikjuGVFp8+jKRyuyi/DVvou
QNIf2IxR1n0C0u7jkRBkq3kA1e8MshFQNzAxRlpLWLM7/QDLzS4KBGkqumU3TtRQ
GTEcQCqKcW5M3uf01apt29yZcv0gcVAXeUisQ55JlAkzZNQkCiZ/Qdof8CDx2N+s
dHMxhpA6j4mGwEhWkKSG2HA5/fTmsx/8oGPZAQPqhQ/Sh69oJLXjHAkUIYBLqZeV
JL7R2MIeyqdGELEg340YwNoaGRxz9KMHrECGrJeOoxSsOqkr+WePJuXyotbuk+G6
Tzm+HpwIzhsVA2KB0xsdi6qHHu/+ipG4bAJQXqqBrBnaw6eDDY05H65GFkrSwquD
V7p1sAYoLz6z5MBwWQcnA8k9suoBFW8fmRgkyS43n3TWtz7sUzqfVrXxjDNukSC7
NHleLVmCjJMJvBTLC+S5UAK5ebd35LW1SjQXIytZv/ve8gUD4pvJAil7rseA6qcv
d1MUv/x+Ylg01jO6h0yC0FfpM5FBEXc2M+G54ODIY7q5QJds0LUN7QK8a58d5/Jw
LnE5vWyIaZ3Rh6/nh+jJkxvPr3iNXgMo7PgZhhdY3+GgKSq3jfiSWKUa3ETF+T/h
sPHgDLo7BiDVsnsxVyxKMPs7/USo9fy8KHgbkNvLs4L45RmkHSvOq6KdsaULeGu1
IJ2vUD8L/Q==
=49Y2
-----END PGP SIGNATURE-----
