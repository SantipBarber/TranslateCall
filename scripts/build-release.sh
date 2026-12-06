#!/usr/bin/env bash
set -euo pipefail

# =============================================================================
# TranslateCall — signed and notarized release build (Developer ID, outside the App Store)
#
# Usage:  just release            (or ./scripts/build-release.sh)
#
# Output: build/release/TranslateCall-<MARKETING_VERSION>.dmg, signed, notarized and stapled.
#
# Prerequisites (one-off, see vault "Distribución y lanzamiento"):
#   - "Developer ID Application" certificate of team $TEAM_ID in the login keychain
#   - notarytool credentials, one of:
#     a) App Store Connect API key (preferred): ~/.private_keys/notary.env defining
#        NOTARY_KEY_ID, NOTARY_ISSUER and NOTARY_KEY_PATH (the AuthKey_<id>.p8 file);
#        the same variables can also come from the environment.
#     b) keychain profile, created in a real terminal (it prompts for an app-specific
#        password from account.apple.com):
#          xcrun notarytool store-credentials TranslateCallProfile --apple-id <apple-id> --team-id <team>
# =============================================================================

APP_NAME="TranslateCall"
TEAM_ID="${TEAM_ID:-8H8Q5Q22R6}"
NOTARYTOOL_PROFILE="${NOTARYTOOL_PROFILE:-TranslateCallProfile}"
BUILD_DIR="build/release"
ARCHIVE_PATH="${BUILD_DIR}/${APP_NAME}.xcarchive"
EXPORT_PATH="${BUILD_DIR}/export"
APP_PATH="${EXPORT_PATH}/${APP_NAME}.app"

command -v xcrun >/dev/null || { echo "ERROR: xcrun not found — install Xcode" >&2; exit 1; }
IDENTITY=$(security find-identity -v -p codesigning \
    | awk -F'"' -v team="(${TEAM_ID})" 'index($2, "Developer ID Application: ") == 1 && index($2, team) { print $2; exit }')
[[ -n "${IDENTITY}" ]] || { echo "ERROR: no 'Developer ID Application' certificate for team ${TEAM_ID} in the keychain" >&2; exit 1; }
NOTARY_ENV="${NOTARY_ENV:-${HOME}/.private_keys/notary.env}"
# shellcheck source=/dev/null
[[ -z "${NOTARY_KEY_ID:-}" && -f "${NOTARY_ENV}" ]] && source "${NOTARY_ENV}"
if [[ -n "${NOTARY_KEY_ID:-}" ]]; then
    [[ -n "${NOTARY_ISSUER:-}" && -f "${NOTARY_KEY_PATH:-}" ]] \
        || { echo "ERROR: NOTARY_KEY_ID set but NOTARY_ISSUER or NOTARY_KEY_PATH missing (see header)" >&2; exit 1; }
    NOTARY_AUTH=(--key "${NOTARY_KEY_PATH}" --key-id "${NOTARY_KEY_ID}" --issuer "${NOTARY_ISSUER}")
    NOTARY_DESC="API key ${NOTARY_KEY_ID}"
else
    NOTARY_AUTH=(--keychain-profile "${NOTARYTOOL_PROFILE}")
    NOTARY_DESC="keychain profile ${NOTARYTOOL_PROFILE}"
fi
xcrun notarytool history "${NOTARY_AUTH[@]}" >/dev/null 2>&1 \
    || { echo "ERROR: notarytool credentials (${NOTARY_DESC}) missing or rejected (see header)" >&2; exit 1; }

VERSION=$(xcodebuild -showBuildSettings -scheme "${APP_NAME}" -configuration Release 2>/dev/null \
    | awk '$1 == "MARKETING_VERSION" { print $3; exit }')
[[ -n "${VERSION}" ]] || { echo "ERROR: could not read MARKETING_VERSION" >&2; exit 1; }
ZIP_PATH="${BUILD_DIR}/${APP_NAME}-${VERSION}.zip"
DMG_PATH="${BUILD_DIR}/${APP_NAME}-${VERSION}.dmg"
STAGING_DIR="${BUILD_DIR}/dmg-staging"

echo "▶ TranslateCall ${VERSION} — ${IDENTITY}, notary ${NOTARY_DESC}"
rm -rf "${BUILD_DIR}"
mkdir -p "${BUILD_DIR}"

echo "▶ 1/5 Archive"
xcodebuild archive -quiet \
    -scheme "${APP_NAME}" \
    -configuration Release \
    -destination "generic/platform=macOS" \
    -archivePath "${ARCHIVE_PATH}" \
    DEVELOPMENT_TEAM="${TEAM_ID}"

echo "▶ 2/5 Export (Developer ID, hardened runtime)"
xcodebuild -exportArchive -quiet \
    -archivePath "${ARCHIVE_PATH}" \
    -exportPath "${EXPORT_PATH}" \
    -exportOptionsPlist scripts/ExportOptions.plist
codesign --verify --deep --strict "${APP_PATH}"
codesign -dv "${APP_PATH}" 2>&1 | grep -E "^(Authority=Developer ID Application|TeamIdentifier)"

echo "▶ 3/5 Notarize the app"
ditto -c -k --keepParent "${APP_PATH}" "${ZIP_PATH}"
xcrun notarytool submit "${ZIP_PATH}" "${NOTARY_AUTH[@]}" --wait --timeout 30m
xcrun stapler staple "${APP_PATH}"

echo "▶ 4/5 DMG"
mkdir -p "${STAGING_DIR}"
cp -R "${APP_PATH}" "${STAGING_DIR}/"
ln -s /Applications "${STAGING_DIR}/Applications"
hdiutil create -quiet -volname "${APP_NAME} ${VERSION}" -srcfolder "${STAGING_DIR}" -ov -format UDZO "${DMG_PATH}"
rm -rf "${STAGING_DIR}"
codesign --sign "${IDENTITY}" --timestamp "${DMG_PATH}"

echo "▶ 5/5 Notarize the DMG"
xcrun notarytool submit "${DMG_PATH}" "${NOTARY_AUTH[@]}" --wait --timeout 30m
xcrun stapler staple "${DMG_PATH}"
spctl --assess --type open --context context:primary-signature -v "${DMG_PATH}"
spctl --assess --type execute -v "${APP_PATH}"

echo "✓ ${DMG_PATH} ($(du -sh "${DMG_PATH}" | cut -f1))"
echo "  Tag and GitHub release are separate steps: git tag v${VERSION} && gh release create v${VERSION} ${DMG_PATH}"
