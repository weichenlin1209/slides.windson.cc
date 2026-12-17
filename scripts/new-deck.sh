#!/usr/bin/env bash
set -euo pipefail

usage() {
  printf 'Usage: %s <deck-name> [title]\n' "${0##*/}" >&2
  printf 'Example: %s my-deck "My Deck"\n' "${0##*/}" >&2
}

if [[ $# -lt 1 || $# -gt 2 ]]; then
  usage
  exit 2
fi

deck_name=$1
title=${2:-}

if [[ ! "$deck_name" =~ ^[a-z0-9]+(-[a-z0-9]+)*$ ]]; then
  printf 'Invalid deck name: use lowercase letters, digits, and single hyphens.\n' >&2
  exit 2
fi

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
deck_dir="$repo_root/decks/$deck_name"

if [[ -e "$deck_dir" ]]; then
  printf 'Deck already exists: %s\n' "$deck_dir" >&2
  exit 1
fi

if ! command -v node >/dev/null 2>&1; then
  printf 'Node.js is required to generate valid package.json and frontmatter.\n' >&2
  exit 1
fi

mkdir -p "$deck_dir/public"

node - "$deck_dir" "$deck_name" "$title" <<'NODE'
const fs = require('node:fs')
const path = require('node:path')

const [deckDir, deckName, requestedTitle] = process.argv.slice(2)
const title = (requestedTitle || deckName.split('-').map(word => word[0].toUpperCase() + word.slice(1)).join(' '))
  .replace(/\s+/g, ' ')
  .trim()

if (!title) {
  throw new Error('Deck title cannot be empty')
}

const packageJson = {
  name: deckName,
  private: true,
  scripts: {
    dev: 'slidev',
    build: 'slidev build',
  },
  devDependencies: {
    '@slidev/cli': '^53.5.1',
    '@slidev/theme-default': '^0.25.0',
  },
}

fs.writeFileSync(path.join(deckDir, 'package.json'), `${JSON.stringify(packageJson, null, 2)}\n`)
fs.writeFileSync(path.join(deckDir, 'public', '.gitkeep'), '')
fs.writeFileSync(path.join(deckDir, 'slides.md'), `---\ntitle: ${JSON.stringify(title)}\ntheme: default\n---\n\n# ${title}\n\nStart adding your slides here.\n`)
NODE

printf 'Created deck at decks/%s\n' "$deck_name"
printf 'Next: pnpm install, then cd decks/%s && pnpm dev\n' "$deck_name"
