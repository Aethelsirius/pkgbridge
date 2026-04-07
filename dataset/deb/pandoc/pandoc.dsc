-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: pandoc
Binary: pandoc, pandoc-data, libghc-pandoc-dev, libghc-pandoc-doc, libghc-pandoc-prof
Architecture: any all
Version: 2.9.2.1-1+deb11u1
Maintainer: Debian Haskell Group <debian-haskell@lists.debian.org>
Uploaders: Jonas Smedegaard <dr@jones.dk> , Kiwamu Okabe <kiwamu@debian.or.jp> , Clint Adams <clint@debian.org>
Homepage: https://pandoc.org/
Standards-Version: 4.5.0
Vcs-Browser: https://salsa.debian.org/haskell-team/pandoc
Vcs-Git: https://salsa.debian.org/haskell-team/pandoc.git
Build-Depends: cdbs, debhelper, dh-buildinfo, ghc, ghc-prof, alex, happy, libghc-aeson-dev (<< 1.5), libghc-aeson-prof, libghc-aeson-pretty-dev (>= 0.8.5), libghc-aeson-pretty-dev (<< 0.9), libghc-aeson-pretty-prof, libghc-attoparsec-dev (<< 0.14), libghc-attoparsec-prof, libghc-base64-bytestring-dev (<< 1.1), libghc-base64-bytestring-prof, libghc-blaze-html-dev (>= 0.9), libghc-blaze-html-dev (<< 0.10), libghc-blaze-html-prof, libghc-blaze-markup-dev (>= 0.8), libghc-blaze-markup-dev (<< 0.9), libghc-blaze-markup-prof, libghc-case-insensitive-dev (>= 1.2), libghc-case-insensitive-dev (<< 1.3), libghc-case-insensitive-prof, libghc-cmark-gfm-dev (>= 0.2), libghc-cmark-gfm-dev (<< 0.3), libghc-cmark-gfm-prof, libghc-data-default-dev (<< 0.8), libghc-data-default-prof, libghc-doclayout-dev (>= 0.3), libghc-doclayout-dev (<< 0.4), libghc-doclayout-prof, libghc-doctemplates-dev (>= 0.8), libghc-doctemplates-dev (<< 0.9), libghc-doctemplates-prof, libghc-emojis-dev (<< 0.2), libghc-emojis-prof, libghc-exceptions-dev (>= 0.8), libghc-exceptions-dev (<< 0.11), libghc-exceptions-prof, libghc-glob-dev (<< 0.11), libghc-glob-prof, libghc-haddock-library-dev (>= 1.8), libghc-haddock-library-dev (<< 1.9), libghc-haddock-library-prof, libghc-hslua-dev (>= 1.0.1), libghc-hslua-dev (<< 1.1), libghc-hslua-prof, libghc-hslua-module-system-dev (>= 0.2), libghc-hslua-module-system-dev (<< 0.3), libghc-hslua-module-system-prof, libghc-hslua-module-text-dev (>= 0.2), libghc-hslua-module-text-dev (<< 0.3), libghc-hslua-module-text-prof, libghc-hsyaml-dev (>= 0.2), libghc-hsyaml-dev (<< 0.3), libghc-hsyaml-prof, libghc-http-dev (<< 1:4000.4), libghc-http-prof, libghc-http-client-dev (>= 0.4.30), libghc-http-client-dev (<< 0.7), libghc-http-client-prof, libghc-http-client-tls-dev (>= 0.2.4), libghc-http-client-tls-dev (<< 0.4), libghc-http-client-tls-prof, libghc-http-types-dev (<< 0.13), libghc-http-types-prof, libghc-ipynb-dev (<< 0.2), libghc-ipynb-prof, libghc-jira-wiki-markup-dev (>= 1.1), libghc-jira-wiki-markup-dev (<< 1.2), libghc-jira-wiki-markup-prof, libghc-juicypixels-dev (<< 3.4), libghc-juicypixels-prof, libghc-network-dev (>= 2.6), libghc-network-prof, libghc-network-uri-dev (<< 2.7), libghc-network-uri-prof, libghc-pandoc-types-dev (>= 1.20), libghc-pandoc-types-dev (<< 1.21), libghc-pandoc-types-prof, libghc-random-dev (<< 1.2), libghc-random-prof, libghc-safe-dev (<< 0.4), libghc-safe-prof, libghc-scientific-dev (<< 0.4), libghc-scientific-prof, libghc-sha-dev (<< 1.7), libghc-sha-prof, libghc-skylighting-dev (>= 0.8.3.2), libghc-skylighting-dev (<< 0.9), libghc-skylighting-prof, libghc-skylighting-core-dev (>= 0.8.3.2), libghc-skylighting-core-dev (<< 0.9), libghc-skylighting-core-prof, libghc-split-dev (<< 0.3), libghc-split-prof, libghc-syb-dev (<< 0.8), libghc-syb-prof, libghc-tagsoup-dev (>= 0.14.6), libghc-tagsoup-dev (<< 0.15), libghc-tagsoup-prof, libghc-temporary-dev (<< 1.4), libghc-temporary-prof, libghc-texmath-dev (>= 0.12.0.1), libghc-texmath-dev (<< 0.13), libghc-texmath-prof, libghc-text-conversions-dev (<< 0.4), libghc-text-conversions-prof, libghc-unicode-transforms-dev (<< 0.4), libghc-unicode-transforms-prof, libghc-unordered-containers-dev (<< 0.3), libghc-unordered-containers-prof, libghc-vector-dev (<< 0.13), libghc-vector-prof, libghc-xml-dev (<< 1.4), libghc-xml-prof, libghc-zip-archive-dev (<< 0.5), libghc-zip-archive-prof, libghc-zlib-dev (<< 0.7), libghc-zlib-prof, libghc-diff-dev (<< 0.5), libghc-executable-path-dev (<< 0.1), libghc-quickcheck2-dev (<< 2.14), libghc-tasty-dev (>= 0.11), libghc-tasty-dev (<< 1.3), libghc-tasty-golden-dev (>= 2.3), libghc-tasty-golden-dev (<< 2.4), libghc-tasty-hunit-dev (<< 0.11), libghc-tasty-lua-dev (<< 0.3), libghc-tasty-quickcheck-dev (<< 0.11), haskell-devscripts, bash-completion
Build-Depends-Indep: ghc-doc, libghc-aeson-doc, libghc-aeson-pretty-doc, libghc-ansi-terminal-doc, libghc-asn1-encoding-doc, libghc-asn1-parse-doc, libghc-asn1-types-doc, libghc-async-doc, libghc-attoparsec-doc, libghc-base-compat-batteries-doc, libghc-base-compat-doc, libghc-base-orphans-doc, libghc-base16-bytestring-doc, libghc-base64-bytestring-doc, libghc-basement-doc, libghc-bitarray-doc, libghc-blaze-builder-doc, libghc-blaze-html-doc, libghc-blaze-markup-doc, libghc-case-insensitive-doc, libghc-cereal-doc, libghc-cmark-gfm-doc, libghc-colour-doc, libghc-connection-doc, libghc-cookie-doc, libghc-cryptonite-doc, libghc-data-default-class-doc, libghc-data-default-doc, libghc-data-default-instances-containers-doc, libghc-data-default-instances-dlist-doc, libghc-data-default-instances-old-locale-doc, libghc-digest-doc, libghc-dlist-doc, libghc-doclayout-doc, libghc-doctemplates-doc, libghc-emojis-doc, libghc-errors-doc, libghc-exceptions-doc, libghc-glob-doc, libghc-haddock-library-doc, libghc-hashable-doc, libghc-hourglass-doc, libghc-hslua-doc, libghc-hslua-module-text-doc, libghc-hslua-module-system-doc, libghc-hsyaml-doc, libghc-http-doc, libghc-http-client-doc, libghc-http-client-tls-doc, libghc-http-types-doc, libghc-hxt-charproperties-doc, libghc-hxt-doc, libghc-hxt-regex-xmlschema-doc, libghc-hxt-unicode-doc, libghc-integer-logarithms-doc, libghc-ipynb-doc, libghc-jira-wiki-markup-doc, libghc-juicypixels-doc, libghc-memory-doc, libghc-mime-types-doc, libghc-network-doc, libghc-network-uri-doc, libghc-old-locale-doc, libghc-pandoc-types-doc, libghc-pem-doc, libghc-primitive-doc, libghc-quickcheck2-doc, libghc-random-doc, libghc-regex-base-doc, libghc-regex-pcre-doc, libghc-safe-doc, libghc-scientific-doc, libghc-sha-doc, libghc-skylighting-core-doc, libghc-skylighting-doc, libghc-socks-doc, libghc-split-doc, libghc-splitmix-doc, libghc-streaming-commons-doc, libghc-syb-doc, libghc-tagged-doc, libghc-tagsoup-doc, libghc-temporary-doc, libghc-texmath-doc, libghc-text-conversions-doc, libghc-th-abstraction-doc, libghc-time-compat-doc, libghc-tls-doc, libghc-transformers-compat-doc, libghc-unicode-transforms-doc, libghc-unordered-containers-doc, libghc-utf8-string-doc, libghc-uuid-types-doc, libghc-vector-doc, libghc-x509-doc, libghc-x509-store-doc, libghc-x509-system-doc, libghc-x509-validation-doc, libghc-xml-doc, libghc-yaml-doc, libghc-zip-archive-doc, libghc-zlib-doc
Package-List:
 libghc-pandoc-dev deb haskell optional arch=any
 libghc-pandoc-doc deb doc optional arch=all
 libghc-pandoc-prof deb haskell optional arch=any
 pandoc deb text optional arch=any
 pandoc-data deb text optional arch=all
Checksums-Sha1:
 6b188382559ba0a5d9c64fb6e9bea481cb9d0d5b 12670164 pandoc_2.9.2.1.orig.tar.gz
 7301459b9d1a562eed79a073bda76f800e1e4a2c 60096 pandoc_2.9.2.1-1+deb11u1.debian.tar.xz
Checksums-Sha256:
 73ee38d29f928f69d6962956c1701c525141aaf6f428a8430f2cd901b191e933 12670164 pandoc_2.9.2.1.orig.tar.gz
 8fd8db70231c3fe9a12c8ea5d18ffe6aef551d933b9a311e1225a110f5353cbd 60096 pandoc_2.9.2.1-1+deb11u1.debian.tar.xz
Files:
 3a403a40c9e5f7179f36c7817b97e83d 12670164 pandoc_2.9.2.1.orig.tar.gz
 287ab20e9c07133bc276341fdc087fd0 60096 pandoc_2.9.2.1-1+deb11u1.debian.tar.xz

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEERpy6p3b9sfzUdbME05pJnDwhpVIFAmTAMeQACgkQ05pJnDwh
pVIgXw//QYDnTEBzp6qF7zgXEeqy5asLtYFHts6Q9T+tU7it9EN+ZUq4T6Lrj5HU
7zHCpqIK8kEgHQbm4OTVXXwMbrii0m0UCYKqlLFXelk8KF5zwdn+dxxdp1IHBN+U
lfy6CRJmjwSQ4hOPC1YVKLMtZ45wCOkdJgfuikCMgXRgcBXWhS+VEWmi+iN3AFCw
afVH4MKLHnuusvGeauv0p1y0Pv5tfUX7f/KIusHOTme5ncyOkBttE8Jna2qgs9Dw
5R8RNwtvey1cprNri3v2RmnN280WLiIAFGSQwCPWwo1TDtPXzPoAdekrwnfecKSe
zR9KLgWgthswEW2XPgdJWxzj/ytMBICZZjUcEKnCiJbCjT/wiw/qkTGXzOgpEh+v
miW0J3hTAPym7k6kHU28evmsz/uifqSc2Z20i1+wwVw5Y5eUZVxBfpeBH5y5VNi/
UrNPo/Veu8dW/s33G1ifnxmezsZ8/KTVYWA1o9XDajLACrj84v6Wktrdyucr3qss
hdKc7NDeQ9ldrakNf4OVvbQay1W0F7fPXjF5602+YAAypifUk11EZYEAUaIv0fav
0Akc8eCbKlEHuWr07uPrMJzT9WITZoB/8Tst0yF4Q2vaB2fBV/AUFGXRoK0WVgZD
+C/O4BXEQCB032tgIkh3Ue5/2GSu1E6o7+jP0k7JhjFaMd7EwuY=
=7Jcv
-----END PGP SIGNATURE-----
