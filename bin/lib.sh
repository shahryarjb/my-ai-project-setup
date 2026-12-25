#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 Mishka Group contributors <https://github.com/shahryarjb/my-ai-project-setup/graphs/contributors>
#
# SPDX-License-Identifier: Apache-2.0
#
# Shared by bin/setup and bin/check: the files of project/ and how a placeholder is filled.

root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)

project_files() {
  (cd "$root/project" && find . -type f ! -name .DS_Store | sed 's|^\./||' | LC_ALL=C sort)
}

# $1 is a path or a text; app, module, name and area are set by the caller.
filled() {
  printf '%s' "$1" | sed -e "s/{{APP}}/$app/g" -e "s/{{MODULE}}/$module/g" -e "s/{{NAME}}/$name/g" -e "s/{{AREA}}/$area/g"
}

# $1 is a file of project/, $2 where the filled copy goes. The file mode is kept.
fill_file() {
  cp -p "$root/project/$1" "$2"
  sed -e "s/{{APP}}/$app/g" -e "s/{{MODULE}}/$module/g" -e "s/{{NAME}}/$name/g" -e "s/{{AREA}}/$area/g" \
    "$root/project/$1" >"$2"
}

valid_names() {
  [[ $app =~ ^[a-z][a-z0-9_]*$ ]] || { echo "app must be snake_case: $app" >&2; return 1; }
  [[ $module =~ ^[A-Z][A-Za-z0-9.]*$ ]] || { echo "module must be CamelCase: $module" >&2; return 1; }
  [[ $name =~ ^[A-Za-z0-9\ ._-]+$ ]] || { echo "name may hold letters, digits, spaces and . _ - : $name" >&2; return 1; }
}
