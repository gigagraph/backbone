# Claude code

## Installation

This guide recommends following [official instalaltion instructions for Claude Code][claude-code-installation].

Download the installation script and verify that it is not malicious:

```bash
CLAUDE_CODE_INSTALL_SCRIPT_PATH="${HOME}/Downloads/claude-code-install.sh"

curl -o "${CLAUDE_CODE_INSTALL_SCRIPT_PATH}" -fsSL https://claude.ai/install.sh
```

Open the script in the text editor and ensure the script does not do anything malicious.

Give the script execute permissions and run it to install Claude Code

```bash
chmod +x "$CLAUDE_CODE_INSTALL_SCRIPT_PATH"
"${CLAUDE_CODE_INSTALL_SCRIPT_PATH}"
```

## Useful links

[claude-code-installation]: https://code.claude.com/docs/en/quickstart

- [claude-code-installation][claude-code-installation]
