# Ghostty

## Installation

> [!NOTE]
>
> Ensure you have the following language toolhcains:
> - [`nix`](../../system-setup/toolchains/nix/README.md).
>
> [You can verify the versions of the installed toolcahins with the script](../../system-setup/toolchains/README.md#verify-versions-of-the-installed-toolchains).

This guide [recommends building Ghostty from sources][ghosty-docs-build-from-sources] using the host toolchain.

Install dependencies:

```bash
sudo apt update -y
sudo apt install -y \
  minisign \
  libgtk-4-dev \
  libgtk4-layer-shell-dev \
  libadwaita-1-dev \
  gettext \
  libxml2-utils
```

Download Ghostty source tarball-based build:

```bash
GHOSTTY_VERSION="<version>"
curl -O --output-dir "${HOME}/Downloads" "https://release.files.ghostty.org/${GHOSTTY_VERSION}/ghostty-${GHOSTTY_VERSION}.tar.gz"
curl -O --output-dir "${HOME}/Downloads" "https://release.files.ghostty.org/${GHOSTTY_VERSION}/ghostty-${GHOSTTY_VERSION}.tar.gz.minisig"
```

Verify the download:

```bash
cd "${HOME}/Downloads"
minisign -Vm ./ghostty-${GHOSTTY_VERSION}.tar.gz -P 'RWQlAjJC23149WL2sEpT/l0QKy7hMIFhYdQOFy0Z7z7PbneUgvlsnYcV'
```

Unpack the source code:

```bash
tar -xf "ghostty-${GHOSTTY_VERSION}.tar.gz"
cd "./ghostty-${GHOSTTY_VERSION}"
```

It is recommended to build ghostty using the host `zig` toolchain to properly link the build against system libraries.

```bash
zig build -p "${HOME}/.local/opt/ghostty" -Doptimize=ReleaseFast
```

Create a desktop entry:

```bash
cat << EOF | sed 's/^[[:space:]]*//; s/[[:space:]]*$//' > "${XDG_DATA_HOME:-${HOME}/.local/share}/applications/ghostty.desktop"
[Desktop Entry]
Name=Ghostty
GenericName=Ghostty
Exec=${HOME}/.local/opt/ghostty/bin/ghostty
Terminal=false
Icon=${HOME}/.local/opt/ghostty/share/icons/hicolor/256x256/apps/com.mitchellh.ghostty.png
Type=Application
Categories=System;Development;TerminalEmulator;
Comment=A fast, feature-rich, cross-platform terminal emulator
StartupWMClass=com.mitchellh.ghostty
EOF
```

Give the desktop entry file execute permissions:

```bash
chmod +x "${XDG_DATA_HOME:-${HOME}/.local/share}/applications/ghostty.desktop"
```

## Useful links

- [ghosty-docs][ghosty-docs]
    - [ghosty-docs-build-from-sources][ghosty-docs-build-from-sources]
- [ghosty-github][ghosty-github]

[ghosty-docs]: https://ghostty.org/docs
[ghosty-docs-build-from-sources]: https://ghostty.org/docs/install/build#debian-and-ubuntu
[ghosty-github]: https://github.com/ghostty-org/ghostty

### Integrate `ghostty` with other programs

#### zsh

See the corresponding section in the [zsh docs file in this repo](../zsh/README.md#ghostty).
