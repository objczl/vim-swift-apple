#!/bin/zsh
set -eu
export PATH="/usr/local/bin:/opt/homebrew/bin:$PATH"
cd "$HOME/Downloads"
[[ ! -e vim && ! -L vim ]] || { rtk proxy echo "vim already exists"; exit 1; }
work=$(rtk proxy mktemp -d "$PWD/.swift-vim.XXXXXXXX")
trap 'rtk proxy rm -rf -- "$work"' EXIT
rtk git clone --depth=1 --branch main --filter=blob:none --no-checkout https://github.com/swiftlang/swift.git "$work/swift"
rtk git -C "$work/swift" checkout HEAD -- utils/vim
rtk git -C "$work/swift" diff --exit-code HEAD -- utils/vim
rtk proxy mv -n "$work/swift/utils/vim" ./vim
rtk ls vim
