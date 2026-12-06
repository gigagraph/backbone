#!/usr/bin/env bash

# https://specifications.freedesktop.org/basedir-spec/latest/
XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-${HOME}/.config}"

# https://stackoverflow.com/questions/59895/how-do-i-get-the-directory-where-a-bash-script-is-located-from-within-the-script
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &> /dev/null && pwd)"

GHOSTTY_CONFIG_DIR="${XDG_CONFIG_HOME}/ghostty"

commands_to_run=(
  "rm -rf ${GHOSTTY_CONFIG_DIR}"
  "ln -s ${SCRIPT_DIR}/config/ ${GHOSTTY_CONFIG_DIR}"
)

echo "The script will replace your ghostty config with the config from this repo:"
for command in "${commands_to_run[@]}"; do
  echo "\$ ${command}"
done

echo "Run the commands?"
select yn in "yes" "no"; do
  case "${yn}" in
    'yes')
      for command in "${commands_to_run[@]}"; do
        eval "${command}"
      done
      break
      ;;

    *) break ;;

  esac
done
