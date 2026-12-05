# Matlab

## Installation

This guide recommends installing Matlab via `mpm`.

Download `mpm` from the official website and make it executable:

```bash
sudo wget https://www.mathworks.com/mpm/glnxa64/mpm -O /usr/local/bin/mpm
chmod +x /usr/local/bin/mpm
```

Prepare the environment for installation:

```bash
mkdir -p "${HOME}/.local/opt/matlab"
```

Install Matlab via `mpm`:

```bash
./install-latest.sh
```

Create a desktop entry:

```bash
cat << EOF | sed 's/^[[:space:]]*//; s/[[:space:]]*$//' > "${XDG_DATA_HOME:-${HOME}/.local/share}/applications/matlab.desktop"
[Desktop Entry]
Name=Matlab
GenericName=Matlab
Exec=${HOME}/.local/opt/matlab/bin/matlab -desktop
Terminal=false
Icon=${HOME}/.local/opt/matlab/bin/glnxa64/cef_resources/matlab_icon.png
Type=Application
Categories=Development;Science;Math;
Comment=Matlab
StartupWMClass=MATLAB
EOF
```

Give the desktop entry file execute permissions:

```bash
chmod +x "${XDG_DATA_HOME:-${HOME}/.local/share}/applications/firefox_dev.desktop"
```
