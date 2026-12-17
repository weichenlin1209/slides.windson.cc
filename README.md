# Slide Decks

This repository hosts independent Slidev presentations under `decks/`. Each deck is published at `/<deck-name>/` on `slide.windson.cc`.

## Add a deck

Create `decks/my-deck/slides.md` and a `package.json` with `@slidev/cli` in `devDependencies`:

```json
{
  "name": "my-deck",
  "private": true,
  "scripts": {
    "dev": "slidev",
    "build": "slidev build"
  },
  "devDependencies": {
    "@slidev/cli": "^53.5.1",
    "@slidev/theme-default": "^0.25.0"
  }
}
```

Optional `title` and `date` values in the `slides.md` YAML frontmatter are shown on the generated index page. Put deck-specific static assets in that deck's `public/` directory.

## Develop

```sh
cd decks/my-deck
pnpm install
pnpm dev
```

## Build and preview

From the repository root:

```sh
./scripts/build.sh
python3 -m http.server -d dist 8080
```

Open `http://localhost:8080/` for the deck list. The build script prefers pnpm when available and falls back to npm install plus `npx` otherwise.
