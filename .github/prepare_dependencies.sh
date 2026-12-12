# The fork's CI (build.yml / upstream-release-sync.yml, both inherited from
# newer upstream) runs this before xcodebuild. Newer upstream vendors
# OpenSSL.xcframework under Dependencies/; the 3.8.0 base instead vendors it as
# the `OpenSSL` git submodule at OpenSSL/Frameworks/OpenSSL.xcframework, which
# actions/checkout does not populate (the sync branch is checked out after the
# checkout step, and 3.8.0's OpenSSL submodule entry is absent from the default
# branch's .gitmodules). Materialise the framework for the layout in use.
set -eu

OPENSSL_URL=https://github.com/krzyzanowskim/OpenSSL/releases/download/3.6.5000/OpenSSL.xcframework.zip

fetch_openssl() {
    curl -LO "$OPENSSL_URL"
    unzip -q OpenSSL.xcframework.zip
    rm -f OpenSSL.xcframework.zip
}

if [ -d Dependencies ]; then
    # newer upstream layout
    if [ ! -d Dependencies/OpenSSL.xcframework ]; then
        fetch_openssl
        mv OpenSSL.xcframework Dependencies/OpenSSL.xcframework
    fi
elif [ ! -d OpenSSL/Frameworks/OpenSSL.xcframework ]; then
    # 3.8.0 layout: the OpenSSL submodule is not checked out on the runner
    mkdir -p OpenSSL/Frameworks
    fetch_openssl
    mv OpenSSL.xcframework OpenSSL/Frameworks/OpenSSL.xcframework
fi

exit 0
