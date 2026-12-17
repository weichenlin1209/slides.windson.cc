# slide.windson.cc
這就是我拿來放簡報的網站，利用 `slidev` 製成。

## 新增簡報
```sh
./scripts/new-deck.sh my-deck "My Deck"
pnpm install
cd decks/my-deck
pnpm dev
```

## 預覽
```sh
cd decks/my-deck
pnpm dev
```

## Build and preview
在根目錄執行
```sh
./scripts/build.sh
python3 -m http.server -d dist 8080
```

