# Fork build helper. Upstream 0f09479 ("Switch to Security.framework signer,
# remove ZSign and OpenSSL") dropped the OpenSSL.xcframework dependency this
# script used to fetch, and the project no longer references it.
# upstream-release-sync.yml still invokes this path, so keep it as a guarded
# no-op instead of letting the build step die with 127.
if [ -d Dependencies ] && grep -q "OpenSSL.xcframework" LiveContainer.xcodeproj/project.pbxproj 2>/dev/null; then
curl -LO https://github.com/krzyzanowskim/OpenSSL/releases/download/3.6.5000/OpenSSL.xcframework.zip
unzip OpenSSL.xcframework.zip
rm OpenSSL.xcframework.zip
mv OpenSSL.xcframework Dependencies/OpenSSL.xcframework
fi
exit 0