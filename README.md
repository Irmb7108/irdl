# irdl — IR-MB Terminal Downloader

![irdl preview](assets/preview.png)


Lightweight, zero-dependency Python 3 terminal downloader styled with a clean dark/cyan/green palette for Arch Linux & Fish.

## Features
- Multi-connection segmented downloads (`-x 4` up to `16`) with automatic single-stream fallback
- True resume (`.part` + `.irdl.json` per segment)
- Series auto-grouping (`--series` -> `<Series>/Season XX/`)
- Multi-file queue (`-j 2`, `-i urls.txt`)
- Completion sound (`--sound`, `--no-sound`) and desktop notifications (`--notify`)
- `--sha256` verification, `--limit 2M`, `--skip-existing`, custom headers/referer

## Install (Arch Linux / Fish)
```fish
mkdir -p ~/.local/bin
cp irdl ~/.local/bin/irdl
chmod 755 ~/.local/bin/irdl
```

## Fish Shortcuts
```fish
function irdlf
    irdl -x 16 -r 15 -t 45 -d ~/Videos/movie --notify $argv
end

function irdls
    irdl -x 16 -r 15 -t 45 -j 2 -d ~/Videos/movie --series --notify $argv
end
```
