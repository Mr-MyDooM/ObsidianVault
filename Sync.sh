#!/bin/bash

# CONFIG
VAULT_PATH="$HOME/Documents/ObsidianVault"
ENCRYPTED_PATH="$HOME/Documents/EncryptedVault"
AGE_PUBLIC_KEY="age1qunu68r809fgsnq6a6x2u9wwm7mqz8rj66zlq6hukl9672p694sshc5s5z"  # Replace with your actual age public key

# Cleanup previous encrypted files
rm -rf "$ENCRYPTED_PATH"
mkdir -p "$ENCRYPTED_PATH"

# Copy non-markdown files (attachments, images, etc.)
rsync -av --exclude='*.md' "$VAULT_PATH/" "$ENCRYPTED_PATH/"

# Encrypt all .md files
find "$VAULT_PATH" -type f -name '*.md' | while read -r file; do
    relative_path="${file#$VAULT_PATH/}"
    encrypted_file="$ENCRYPTED_PATH/${relative_path}.age"
    mkdir -p "$(dirname "$encrypted_file")"
    age -r "$AGE_PUBLIC_KEY" -o "$encrypted_file" "$file"
done

# Git operations
cd "$HOME/Documents/EncryptedVault"
git init
git remote add origin git@github.com:Mr-MyDooM/ObsidianVault.git  # or use https
git branch -M main
git add .
git commit -m "Initial encrypted vault commit"
git push -u origin main --force
