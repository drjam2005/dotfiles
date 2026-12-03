#!/usr/bin/env bash

DOTFILES="$HOME/dotfiles"

mkdir -p "$DOTFILES"

cd "$HOME/.config" || exit 1

selected=$(printf '%s\n' */ | gum choose --no-limit) || exit 0

[[ -z "$selected" ]] && exit 0

while IFS= read -r package; do
    package="${package%/}"

    src="$HOME/.config/$package"
    dst="$DOTFILES/$package/.config"

    if [[ -L "$src" || -e "$dst/$package" ]]; then
        echo "Skipping $package"
        continue
    fi

    mkdir -p "$dst" || continue
    mv -- "$src" "$dst/" || continue

    if stow -d "$DOTFILES" -t "$HOME" "$package"; then
        echo "Imported $package"
    else
        mv -- "$dst/$package" "$src"
        echo "Failed to import $package"
    fi
done <<< "$selected"
