#!/usr/bin/env python3
"""Work out a games.json entry for a Ren'Py game on itch.io, or add one to games.json.

  add_game.py detect <page_url> <uploads.txt> <page.html> [label] [id] [renpy]
      Prints the new entry as JSON. uploads.txt is the output of scripts/itch_uploads.sh,
      page.html the game's itch.io page. Empty label/id/renpy mean "work it out".
  add_game.py apply <entry.json> <games.json>
      Appends the entry; fails if the id or the page is already there.
"""
import html
import json
import re
import sys

# Ren'Py names its downloads "<Name>-<version>-<platform>.zip". Prefer the PC build (Windows + Linux),
# then the "market" build (all desktop platforms), then Windows only. Mac zips have another layout.
KINDS = ["pc", "market", "win"]
VERSIONED = r"(?P<prefix>.+?)-v?(?P<version>\d+(?:\.\d+)*)-(?P<kind>{kinds})(?: \(\d+\))?\.zip"
UNVERSIONED = r"(?P<prefix>.+?)-(?P<kind>{kinds})(?: \(\d+\))?\.zip"


def fail(msg):
    sys.exit("add_game: " + msg)


def slugify(text):
    return re.sub(r"[^a-z0-9]+", "-", text.lower()).strip("-")


def detect(page, uploads_path, page_html_path, label="", game_id="", renpy=""):
    page = page.rstrip("/")
    m = re.fullmatch(r"https://([a-z0-9-]+)\.itch\.io/([a-z0-9_-]+)", page)
    if not m:
        fail(f"not an itch.io game page: {page} (expected https://<creator>.itch.io/<game>)")
    creator, page_slug = m.groups()

    if not label:
        s = open(page_html_path, encoding="utf-8", errors="replace").read()
        t = re.search(r'<h1[^>]*class="[^"]*game_title[^"]*"[^>]*>(.*?)</h1>', s, re.S) \
            or re.search(r'<meta property="og:title" content="([^"]+)"', s)
        label = html.unescape(re.sub(r"<[^>]+>", "", t.group(1))).strip() if t else page_slug.replace("-", " ").title()

    uploads = []
    for line in open(uploads_path, encoding="utf-8"):
        if "\t" in line:
            uid, name = line.rstrip("\n").split("\t", 1)
            uploads.append((uid, name))
    if not uploads:
        fail("no downloadable files found (is the game free or name-your-own-price?)")

    entry = None
    for kind in KINDS:
        found = []
        for uid, name in uploads:
            v = re.fullmatch(VERSIONED.format(kinds=re.escape(kind)), name)
            if v:
                key = tuple(int(x) for x in v["version"].split("."))
                found.append((key, v["version"], v["prefix"], uid, name))
        if found:
            found.sort()
            key, version, prefix, uid, name = found[-1]
            pattern = re.escape(prefix) + r"-v?(\d+(?:\.\d+)*)-" + re.escape(kind) + r"(?: \(\d+\))?\.zip"
            entry = dict(upload_id=uid, version=version, pattern=pattern, auto_update=True, file=name)
            break
        plain = [(uid, name) for uid, name in uploads if re.fullmatch(UNVERSIONED.format(kinds=re.escape(kind)), name)]
        if plain:
            uid, name = plain[0]
            entry = dict(upload_id=uid, version="1.0", pattern=None, auto_update=False, file=name)
            break
    if entry is None:
        # Fallback for uploads with a custom display name, e.g. "Echo - The Full Visual Novel [PC Build 1.01]".
        other = r"mac|osx|linux|android|apk|ios|legacy|soundtrack|ost|artbook|patch"
        pcs = [(uid, n) for uid, n in uploads
               if re.search(r"(?i)\b(pc|windows|win)\b", n) and not re.search(rf"(?i)\b({other})\b", n)]
        if pcs:
            uid, name = pcs[0]
            nums = list(re.finditer(r"\d+(?:\.\d+)*", name))
            if nums:
                v = nums[-1]
                pattern = re.escape(name[:v.start()]) + r"(\d+(?:\.\d+)*)" + re.escape(name[v.end():])
                entry = dict(upload_id=uid, version=v.group(), pattern=pattern, auto_update=True, file=name)
            else:
                entry = dict(upload_id=uid, version="1.0", pattern=None, auto_update=False, file=name)
    if entry is None:
        names = ", ".join(n for _, n in uploads)
        fail(f"no Ren'Py PC/Windows zip among the downloads ({names}). "
             "Only Ren'Py games with a PC or Windows .zip can be added this way.")

    game_id = slugify(game_id or page_slug)
    name = re.sub(r"[^A-Za-z0-9]", "", label.title() if label.islower() else label) or game_id.replace("-", "")
    file_name = entry.pop("file")
    return {
        "id": game_id,
        "label": label,
        "name": name,
        "page": page,
        "upload_id": entry["upload_id"],
        "version": entry["version"],
        "renpy": renpy or "auto",
        "bundle_id": "io.github.echo-ios." + re.sub(r"[^a-z0-9]", "", game_id),
        "pattern": entry["pattern"],
        "auto_update": entry["auto_update"],
        "notes": f"By {creator}; added with the 'Add a game' workflow from upload '{file_name}'."
                 + ("" if entry["auto_update"] else " The file name has no version number, so there are no automatic update checks."),
    }


def apply(entry_path, games_path):
    entry = json.load(open(entry_path, encoding="utf-8"))
    games = json.load(open(games_path, encoding="utf-8"))
    for g in games:
        if g["id"] == entry["id"]:
            fail(f"a game with id '{entry['id']}' is already in games.json ({g['label']})")
        if g["page"].rstrip("/") == entry["page"].rstrip("/"):
            fail(f"{entry['page']} is already in games.json as '{g['id']}'")
    games.append(entry)
    with open(games_path, "w", encoding="utf-8") as f:
        json.dump(games, f, indent=2, ensure_ascii=False)
        f.write("\n")


if __name__ == "__main__":
    if len(sys.argv) >= 5 and sys.argv[1] == "detect":
        args = sys.argv[2:] + [""] * (6 - len(sys.argv[2:]))
        print(json.dumps(detect(*args[:6]), indent=2, ensure_ascii=False))
    elif len(sys.argv) == 4 and sys.argv[1] == "apply":
        apply(sys.argv[2], sys.argv[3])
    else:
        sys.exit(__doc__)
