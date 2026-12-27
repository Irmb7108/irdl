# irdl — IR-MB Terminal Downloader
n<p align="center"><img src="assets/preview.png" width="760" alt="irdl preview" /></p>

A lightweight, zero-dependency Python 3 terminal downloader styled with the **Red Protocol** palette (`#25D8DF` cyan, `#FF3344` red, `#39FF88` green).

## Features
- **Parallel segmented downloads** (`-x 4` default, up to `16`) with automatic fallback to single-stream when `Accept-Ranges: bytes` is unsupported.
- **True resume** (`Ctrl+C` saves `.part` + `.irdl.json` per segment; rerun the same command to continue).
- **Live Red Protocol dashboard** with progress bar, speed, ETA, per-segment strip (`■ ▪ ▫`), and multi-file queue (`-j 2`).
- **Smart filename detection** (`Content-Disposition` / RFC 5987, ignores `?v=...` query params).
- **Extras:** `--sha256` verification, `--limit 2M` rate limiter, `--skip-existing`, `-i urls.txt` batch queue, `--notify`, `-H` custom headers, `-e` Referer, and `--plain` mode for pipes.

## Install on Arch Linux (Fish)

One-line install:

```fish
curl -fsSL https://raw.githubusercontent.com/Irmb7108/irdl/main/install.sh | bash
```

Or manually:

```fish
mkdir -p ~/.local/bin
cp irdl ~/.local/bin/irdl
chmod 755 ~/.local/bin/irdl
```

Optional fast shortcut (`irdlf` — saves to `~/Downloads` with 8 threads, similar to `moxf`):

```fish
printf '%s\n' \
  'function irdlf --description "Fast download to ~/Downloads"' \
  '    irdl -x 8 -d ~/Downloads --notify $argv' \
  'end' \
  > ~/.config/fish/functions/irdlf.fish
```

## Examples

```fish
irdl "https://example.com/file.mkv?v=123"
irdl -x 8 -d ~/Downloads "https://example.com/movie.mkv"
irdl -i urls.txt -j 3
irdl --limit 2M --sha256 <hash> "https://example.com/archlinux.iso"
```
