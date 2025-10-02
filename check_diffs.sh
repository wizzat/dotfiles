#!/bin/bash
diff -u ~/.ackrc ackrc
diff -u ~/.gitconfig gitconfig
diff -u ~/.gitignore_global gitignore_global
diff -u ~/.config/pep8 config/pep8
diff -u ~/.config/nvim/init.lua config/nvim/init.lua

# Check shell configs - show what would be sourced vs. what's in dotfiles
echo "=== Bash configuration comparison ==="
if grep -q "~/work/dotfiles/bashrc" ~/.bashrc 2>/dev/null; then
    echo "✓ ~/.bashrc sources ~/work/dotfiles/bashrc"
else
    echo "✗ ~/.bashrc does not source ~/work/dotfiles/bashrc"
fi

echo "=== Zsh configuration comparison ==="
if [[ -f ~/.zshrc ]]; then
    if grep -q "~/work/dotfiles/zshrc" ~/.zshrc 2>/dev/null; then
        echo "✓ ~/.zshrc sources ~/work/dotfiles/zshrc"
    else
        echo "✗ ~/.zshrc does not source ~/work/dotfiles/zshrc"
    fi
else
    echo "✗ ~/.zshrc does not exist"
fi
