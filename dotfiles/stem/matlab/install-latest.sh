#!/usr/bin/env bash

# https://stackoverflow.com/questions/59895/how-do-i-get-the-directory-where-a-bash-script-is-located-from-within-the-script
SCRIPT_DIR="$(cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd)"

MPM_INSTALL_CONFIG_TPL_FILENAME="mpm-input-r2026b.txt.tpl"

MATLAB_DEST="${HOME}/.local/opt/matlab"
SUPPORT_PACKAGE_DESTINATION_FOLDER="${MATLAB_DEST}/spkgs"

SUBSTITUTED_INSTALL_CONFIG_PATH="$(mktemp "${TMPDIR:-/tmp}/${MPM_INSTALL_CONFIG_TPL_FILENAME%.*}.XXXXXX")"
trap 'rm -rf "${SUBSTITUTED_INSTALL_CONFIG_PATH}"' EXIT

mkdir -p "${MATLAB_DEST}" "${SUPPORT_PACKAGE_DESTINATION_FOLDER}"

# shellcheck disable=SC2016
env MATLAB_DEST="${MATLAB_DEST}" \
    SUPPORT_PACKAGE_DESTINATION_FOLDER="${SUPPORT_PACKAGE_DESTINATION_FOLDER}" \
  \
  envsubst '${MATLAB_DEST} ${SUPPORT_PACKAGE_DESTINATION_FOLDER}' < "${SCRIPT_DIR}/${MPM_INSTALL_CONFIG_TPL_FILENAME}" > "${SUBSTITUTED_INSTALL_CONFIG_PATH}"

mpm install --inputfile "${SUBSTITUTED_INSTALL_CONFIG_PATH}"
