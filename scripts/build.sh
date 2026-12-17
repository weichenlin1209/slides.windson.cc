#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
decks_dir="$repo_root/decks"
dist_dir="$repo_root/dist"

rm -rf "$dist_dir"
mkdir -p "$dist_dir"

if command -v pnpm >/dev/null 2>&1; then
  package_manager=pnpm
  (
    cd "$repo_root"
    pnpm install --no-frozen-lockfile
  )
else
  package_manager=npm
fi

for deck_dir in "$decks_dir"/*/; do
  [[ -d "$deck_dir" ]] || continue
  deck_name="$(basename "$deck_dir")"
  [[ -f "$deck_dir/slides.md" ]] || continue
  [[ -f "$deck_dir/package.json" ]] || {
    printf 'Missing package.json in %s\n' "$deck_dir" >&2
    exit 1
  }

  printf 'Building %s with %s...\n' "$deck_name" "$package_manager"
  if [[ "$package_manager" == pnpm ]]; then
    (
      cd "$deck_dir"
      pnpm exec slidev build --base "/$deck_name/" --out "../../dist/$deck_name"
    )
  else
    (
      cd "$deck_dir"
      npm install
      npx slidev build --base "/$deck_name/" --out "../../dist/$deck_name"
    )
  fi
done

python3 - "$decks_dir" "$dist_dir/index.html" <<'PY'
from html import escape
from pathlib import Path
import re
import sys

decks_dir = Path(sys.argv[1])
index_path = Path(sys.argv[2])


def frontmatter_value(markdown, key):
    match = re.match(r"\A---\s*\n(.*?)\n---\s*(?:\n|\Z)", markdown, re.S)
    if not match:
        return ""
    value = re.search(rf"(?m)^{re.escape(key)}:\s*(.*?)\s*$", match.group(1))
    if not value:
        return ""
    return value.group(1).strip().strip("\"'")


entries = []
for deck_dir in sorted(path for path in decks_dir.iterdir() if path.is_dir()):
    slides = deck_dir / "slides.md"
    if not slides.is_file() or not (index_path.parent / deck_dir.name / "index.html").is_file():
        continue
    markdown = slides.read_text(encoding="utf-8")
    title = frontmatter_value(markdown, "title") or deck_dir.name
    date = frontmatter_value(markdown, "date")
    date_html = f'<time datetime="{escape(date, quote=True)}">{escape(date)}</time>' if date else ""
    entries.append(
        f'<li><a href="/{escape(deck_dir.name, quote=True)}/">{escape(title)}</a>{date_html}</li>'
    )

items = "\n      ".join(entries) or "<li>No decks built yet.</li>"
html = f"""<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Slide Decks</title>
  <style>
    body {{ max-width: 48rem; margin: 4rem auto; padding: 0 1.25rem; font: 1rem/1.6 system-ui, sans-serif; color: #20232a; }}
    h1 {{ line-height: 1.2; }}
    ul {{ padding: 0; list-style: none; }}
    li {{ display: flex; justify-content: space-between; gap: 1rem; padding: .8rem 0; border-bottom: 1px solid #ddd; }}
    a {{ color: #2457c5; }}
    time {{ color: #626b78; white-space: nowrap; }}
  </style>
</head>
<body>
  <main>
    <h1>Slide Decks</h1>
    <ul>
      {items}
    </ul>
  </main>
</body>
</html>
"""
index_path.write_text(html, encoding="utf-8")
PY

printf 'Built decks into %s\n' "$dist_dir"
