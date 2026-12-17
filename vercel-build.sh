#!/usr/bin/env bash
set -euo pipefail

FLUTTER_VERSION="3.47.5"
FLUTTER_ROOT="/tmp/flutter-${FLUTTER_VERSION}"

if [[ ! -x "${FLUTTER_ROOT}/bin/flutter" ]]; then
  archive="$(mktemp)"
  trap 'rm -f "$archive"' EXIT
  curl --fail --location --retry 3 \
    "https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_${FLUTTER_VERSION}-stable.tar.xz" \
    --output "${archive}"
  mkdir -p "${FLUTTER_ROOT}"
  tar -xJf "${archive}" --strip-components=1 -C "${FLUTTER_ROOT}"
fi

git config --global --add safe.directory "${FLUTTER_ROOT}"

export PATH="${FLUTTER_ROOT}/bin:${PATH}"
flutter config --no-analytics
flutter pub get
flutter build web --release --base-href /
