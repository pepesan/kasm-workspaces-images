#!/usr/bin/env bash
set -u

# Xfce stores launcher trust in per-user GVFS metadata, keyed to each file's
# checksum. Run after kasm_default_profile.sh has populated the real Desktop.
DESKTOP_DIR="${HOME}/Desktop"

[[ -d "${DESKTOP_DIR}" ]] || exit 0
command -v gio >/dev/null 2>&1 || exit 0
command -v dbus-run-session >/dev/null 2>&1 || exit 0

if dbus-run-session -- bash -s -- "${DESKTOP_DIR}" <<'TRUST_LAUNCHERS'
set -u

desktop_dir="$1"
shopt -s nullglob

for launcher in "${desktop_dir}"/*.desktop; do
  [[ -f "${launcher}" ]] || continue

  chmod u+x "${launcher}" || {
    echo "WARNING: could not make launcher executable: ${launcher}" >&2
    continue
  }

  checksum="$(sha256sum -- "${launcher}" | awk '{print $1}')" || continue

  # XFCE 4.14+ uses this checksum safety flag. metadata::trusted is also set
  # for desktops that use the standard GIO trust attribute.
  if gio set -t string "${launcher}" metadata::xfce-exe-checksum "${checksum}"; then
    gio set "${launcher}" metadata::trusted true || true
    echo "Marked XFCE launcher trusted: ${launcher}"
  else
    echo "WARNING: could not mark launcher trusted: ${launcher}" >&2
  fi
done
TRUST_LAUNCHERS
then
  :
else
  echo "WARNING: could not initialize GVFS metadata for XFCE desktop launchers" >&2
fi

exit 0
