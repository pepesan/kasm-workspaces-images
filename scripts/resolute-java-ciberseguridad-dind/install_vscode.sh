#!/usr/bin/env bash
set -euo pipefail

case "$(dpkg --print-architecture)" in
  amd64) vscode_arch=x64 ;;
  arm64) vscode_arch=arm64 ;;
  *) echo "Unsupported architecture: $(dpkg --print-architecture)" >&2; exit 1 ;;
esac

apt-get update
apt-get install -y --no-install-recommends socat
curl -fsSL "https://update.code.visualstudio.com/latest/linux-deb-${vscode_arch}/stable" \
  -o /tmp/vscode-stable.deb
apt-get install -y --no-install-recommends /tmp/vscode-stable.deb

install -d -m 0755 /opt/icons /home/kasm-default-profile/Desktop
curl -fsSL https://kasm-static-content.s3.amazonaws.com/icons/vscode.svg \
  -o /opt/icons/vscode.svg
cat > /home/kasm-default-profile/Desktop/vscode.desktop <<'DESKTOP'
[Desktop Entry]
Version=1.0
Type=Application
Name=Visual Studio Code
Comment=Code editing and development
Exec=/usr/share/code/code --no-sandbox %F
Icon=/opt/icons/vscode.svg
Terminal=false
Categories=Development;IDE;TextEditor;
StartupWMClass=Code
DESKTOP
chmod 0755 /home/kasm-default-profile/Desktop/vscode.desktop
chown 1000:0 /home/kasm-default-profile/Desktop/vscode.desktop
chmod 0644 /opt/icons/vscode.svg

dpkg-query -W -f='Installed VS Code ${Version}\n' code
test -x /usr/share/code/code
test -s /opt/icons/vscode.svg
grep -q '^Exec=/usr/share/code/code --no-sandbox %F$' \
  /home/kasm-default-profile/Desktop/vscode.desktop
grep -q '^Icon=/opt/icons/vscode.svg$' \
  /home/kasm-default-profile/Desktop/vscode.desktop

apt-get clean
rm -rf /var/lib/apt/lists/* /tmp/vscode-stable.deb
