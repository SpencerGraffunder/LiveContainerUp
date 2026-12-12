# The fork's CI (build.yml / upstream-release-sync.yml, both inherited from
# newer upstream) runs this before xcodebuild. Newer upstream downloads
# OpenSSL.xcframework into Dependencies/; the 3.8.0 base vendors OpenSSL as the
# `OpenSSL` git submodule (OpenSSL/Frameworks/OpenSSL.xcframework, checked out
# recursively by the CI checkout step) and has no Dependencies/ directory.
# So: prepare the xcframework only when the newer layout is present.
set -eu

[ -d Dependencies ] || exit 0
[ -d Dependencies/OpenSSL.xcframework ] && exit 0

curl -LO https://github.com/krzyzanowskim/OpenSSL/releases/download/3.6.5000/OpenSSL.xcframework.zip
unzip -q OpenSSL.xcframework.zip
rm OpenSSL.xcframework.zip
mv OpenSSL.xcframework Dependencies/OpenSSL.xcframework
