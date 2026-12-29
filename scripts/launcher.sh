#!/bin/sh
# Each formula substitutes the stable Homebrew opt path when it installs this file.
set -eu
app=@APP@
bundle=${app##*/}
name=${bundle%.app}
exe="$app/Contents/MacOS/$name"
case "$name" in
  BloodClip) id=dev.cyriltovena.bloodshot ;;
  Leech) id=com.github.cyriltovena.leech ;;
  Pulse) id=dev.cyriltovena.pulse ;;
  *) exit 2 ;;
esac

fail() { echo "$name: $*" >&2; exit 1; }

# Homebrew's formula sandbox does not own the user's Applications folder.
# Only an explicit request can create or remove this specific link.
case "${1-}" in
  --link-app|--unlink-app)
    [ "$#" -eq 1 ] || fail "$1 takes no arguments."
    case "${HOME-}" in /*?*) ;; *) fail "Set HOME to your home directory." ;; esac
    dir="$HOME/Applications"
    link="$dir/$bundle"
    [ ! -L "$dir" ] || fail "$dir is a symbolic link. Leaving it unchanged."
    if [ -L "$link" ] || [ -e "$link" ]; then
      if [ ! -L "$link" ] || [ "$(/usr/bin/readlink "$link")" != "$app" ]; then
        fail "$link already exists. Leaving it unchanged."
      fi
      if [ "$1" = --unlink-app ]; then
        /bin/unlink "$link"
        echo "Removed $link"
        exit 0
      fi
    elif [ "$1" = --unlink-app ]; then
      exit 0
    fi
    ;;
esac

if [ -L "$app" ] || [ ! -x "$exe" ] ||
   ! /usr/bin/codesign --verify --deep --strict -R="identifier \"$id\"" "$app" 2>/dev/null; then
  fail "The app in the Homebrew prefix is missing or invalid."
fi

if [ "${1-}" = --link-app ]; then
  if [ -e "/Applications/$bundle" ] || [ -L "/Applications/$bundle" ]; then
    fail "/Applications/$bundle already exists. Check that copy before you switch. No link created."
  fi
  if [ ! -L "$link" ]; then
    /bin/mkdir -p "$dir"
    # Use the directory operand so ln cannot put a link inside another .app.
    /bin/ln -s "$app" "$dir/"
  fi
  # Retire only our previous opt link, and only after the new link works.
  if [ "$name" = BloodClip ]; then
    old="$dir/Bloodshot.app"
    target="${app%/bloodclip/libexec/BloodClip.app}/bloodshot/libexec/Bloodshot.app"
    if [ -L "$old" ] && [ "$(/usr/bin/readlink "$old")" = "$target" ]; then
      /bin/unlink "$old"
      echo "Removed $old"
    fi
  fi
  echo "Linked $link"
  exit 0
fi

if [ "$name" = Leech ]; then
  exec "$exe" "$@"
fi
case "$#" in
  0) exec /usr/bin/open "$app" ;;
  1)
    case "$name:$1" in
      *:--version|Pulse:--sample) exec "$exe" "$1" ;;
      Pulse:--show|Pulse:--pin) exec /usr/bin/open "$app" --args "$1" ;;
    esac
    ;;
esac
case "$name" in
  BloodClip) echo "Usage: bloodclip [--link-app | --unlink-app | --version]" >&2 ;;
  Pulse) echo "Usage: pulse [--link-app | --unlink-app | --show | --pin | --sample | --version]" >&2 ;;
esac
exit 2
