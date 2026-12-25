#!/usr/bin/env python3
"""Write .lrc sidecars from Noctalia's local lyrics cache.

No network access. Only files whose normalized name and duration closely match
a cached, ready lyrics result are written. Existing .lrc files are never touched.
"""
import argparse
import difflib
import json
import os
import re
import subprocess
import sys

MUSIC = "/home/mb41/Music"
CACHE = "/home/mb41/.local/state/noctalia/plugins/data/noctalia/lyrics/cache.jsonl"
EXCLUDE = ("hamilton",)
AUDIO_EXT = (".mp3", ".mp4", ".m4a", ".flac", ".wav", ".ogg", ".opus")
NOISE = re.compile(
    r"\b(official|lyrics?|lyrical|video|audio|vevo|topic|hd|hq|full|song|music|"
    r"visualizer|visualiser|karaoke|cover|live|remix|clip|hdvideo)\b",
    re.I,
)
BRACKET = re.compile(r"[\[\(][^\]\)]*[\]\)]")
YT_ID = re.compile(r"[\[\(][A-Za-z0-9_-]{11}[\]\)]\s*$")


def norm(text):
    text = YT_ID.sub(" ", text or "")
    text = BRACKET.sub(" ", text)
    text = NOISE.sub(" ", text)
    return "".join(ch.lower() for ch in text if ch.isalnum())


def duration_ms(path):
    try:
        out = subprocess.run(
            [
                "ffprobe", "-v", "error",
                "-show_entries", "format=duration",
                "-of", "default=noprint_wrappers=1:nokey=1",
                path,
            ],
            capture_output=True, text=True, timeout=15,
        )
        return int(float(out.stdout.strip()) * 1000)
    except Exception:
        return 0


def load_cache():
    records = []
    if not os.path.exists(CACHE):
        return records
    with open(CACHE, encoding="utf-8") as handle:
        for line in handle:
            if "\t" not in line:
                continue
            try:
                meta, result = json.loads(line.split("\t", 1)[0]), json.loads(line.split("\t", 1)[1])
            except Exception:
                continue
            if meta.get("status") != "ready" or not result.get("lines"):
                continue
            try:
                key = json.loads(meta.get("key", "[]"))
            except Exception:
                continue
            title = key[2] if len(key) > 2 and isinstance(key[2], str) else ""
            artists = key[3] if len(key) > 3 and isinstance(key[3], list) else []
            lines = sorted(
                (ln for ln in result["lines"] if isinstance(ln.get("text"), str)),
                key=lambda ln: ln.get("timeMs", 0),
            )
            if not lines:
                continue
            records.append({
                "title": title,
                "artists": artists,
                "n_title": norm(title),
                "n_artists": {norm(a) for a in artists},
                "duration": int(meta.get("durationMs") or 0),
                "recording": int(result.get("recordingDurationMs") or 0),
                "source": result.get("source", ""),
                "lines": lines,
            })
    return records


def lrc_text(lines):
    out = []
    for ln in lines:
        ms = max(0, int(ln.get("timeMs", 0)))
        mm, ss = divmod(ms // 1000, 60)
        cs = (ms % 1000) // 10
        text = ln["text"].replace("\n", " ").strip()
        if text:
            out.append(f"[{mm:02d}:{ss:02d}.{cs:02d}]{text}")
    return "\n".join(out) + "\n" if out else ""


def pick_match(filename, dur, records):
    stem = os.path.splitext(filename)[0]
    n_full = norm(stem)
    parts = re.split(r"\s+[-–—]\s+", stem, maxsplit=1)
    n_title = norm(parts[-1])
    n_artist = norm(parts[0]) if len(parts) > 1 else ""
    best, best_score = None, -1.0
    for rec in records:
        candidates = [n_full, n_title]
        score = max((difflib.SequenceMatcher(None, c, rec["n_title"]).ratio()
                     if c and rec["n_title"] else 0.0) for c in candidates)
        if n_artist and any(n_artist in a or a in n_artist for a in rec["n_artists"] if a):
            score += 0.08
        ref = rec["duration"] or rec["recording"]
        if dur and ref:
            delta = abs(dur - ref)
            if delta <= 2000:
                score += 0.12
            elif delta <= 5000:
                score += 0.06
            elif delta > 15000:
                score -= 0.25
        if score > best_score:
            best, best_score = rec, score
    return best, best_score


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--dry-run", action="store_true")
    args = parser.parse_args()

    records = load_cache()
    if not records:
        print("No cached lyrics found.")
        return 1

    written, skipped, matched = 0, 0, 0
    for root, dirs, files in os.walk(MUSIC):
        dirs[:] = [d for d in dirs if not any(x in d.lower() for x in EXCLUDE)]
        if any(x in root.lower() for x in EXCLUDE):
            continue
        for name in sorted(files):
            if not name.lower().endswith(AUDIO_EXT):
                continue
            path = os.path.join(root, name)
            lrc_path = os.path.splitext(path)[0] + ".lrc"
            if os.path.exists(lrc_path):
                skipped += 1
                continue
            dur = duration_ms(path)
            rec, score = pick_match(name, dur, records)
            if rec is None or score < 0.80:
                continue
            content = lrc_text(rec["lines"])
            if not content:
                continue
            matched += 1
            if not args.dry_run:
                with open(lrc_path, "w", encoding="utf-8") as handle:
                    handle.write(content)
                written += 1
            print(f"{'WOULD WRITE' if args.dry_run else 'WROTE'} {rel(path)}  score={score:.2f} source={rec['source']}")

    print(f"\nCached results: {len(records)} | matched: {matched} | written: {written} | already had .lrc: {skipped}")
    return 0


def rel(path):
    return os.path.relpath(path, os.path.expanduser("~"))


if __name__ == "__main__":
    sys.exit(main())
