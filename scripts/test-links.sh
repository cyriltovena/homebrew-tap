#!/bin/sh
# Exercise installed launchers without touching the actual user's Applications.
set -eu
prefix=$(brew --prefix "cyriltovena/tap/$1")
launcher="$prefix/bin/$1"
app="$prefix/libexec/$2.app"
test_home=$(mktemp -d)
trap 'rm -rf "$test_home"' EXIT
export HOME="$test_home/Home with spaces"
dir="$HOME/Applications"
link="$dir/$2.app"

refuse() {
  if "$launcher" "$@"; then
    echo "Expected refusal: $*" >&2
    exit 1
  fi
}

"$launcher" --unlink-app
test ! -e "$dir"
refuse --link-app extra
mkdir -p "$link"
refuse --link-app
refuse --unlink-app
rmdir "$link"
ln -s "$HOME/some-other-app" "$link"
refuse --link-app
refuse --unlink-app
test "$(readlink "$link")" = "$HOME/some-other-app"
unlink "$link"
rmdir "$dir"
mkdir "$test_home/elsewhere"
ln -s "$test_home/elsewhere" "$dir"
refuse --link-app
refuse --unlink-app
unlink "$dir"
rmdir "$test_home/elsewhere"

if [ -e "/Applications/$2.app" ] || [ -L "/Applications/$2.app" ]; then
  refuse --link-app
  test ! -L "$link"
  exit 0
fi
if [ "$2" = BloodClip ]; then
  old="$dir/Bloodshot.app"
  mkdir -p "$old"
  "$launcher" --link-app
  rmdir "$old"
  ln -s "$HOME/another-app" "$old"
  "$launcher" --link-app
  test "$(readlink "$old")" = "$HOME/another-app"
  unlink "$old"
  ln -s "$(brew --prefix)/opt/bloodshot/libexec/Bloodshot.app" "$old"
  "$launcher" --link-app
  test ! -L "$old"
fi
"$launcher" --link-app
"$launcher" --link-app
test "$(readlink "$link")" = "$app"
test -x "$link/Contents/MacOS/$2"
codesign --verify --all-architectures --deep --strict "$link"
"$launcher" --unlink-app
"$launcher" --unlink-app
test ! -L "$link" && test -d "$app"
