#!/usr/bin/env bash
set -euo pipefail
ROOT_DIR="${1:-$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)}"
PAGES=(
  site-assets/site-theme.js
  site-assets/site-theme.css
  site-assets/forgeplay-icon-light.webp
  site-assets/arcade/light/workshop.webp
  site-assets/arcade/light/world.webp
  site-assets/arcade/light/tools.webp
  site-assets/arcade/light/explorer.webp
  site-assets/arcade/light/neural.webp
  site-assets/arcade/light/forge-banner.webp
  site-assets/arcade/light/hammer-raised.webp
  site-assets/arcade/light/hammer-down.webp
  site-assets/arcade/light/hammer-contact.webp
  site-assets/arcade/art.js
  site-assets/arcade/arcade.js
  site-assets/arcade/art.css
  site-assets/arcade/arcade.css
  site-assets/arcade/assets/workshop.png
  site-assets/arcade/assets/smith.png
  site-assets/arcade/assets/tools.png
  site-assets/arcade/assets/world.png
  site-assets/arcade/assets/explorer.png
  site-assets/arcade/assets/neural.png
  site-assets/arcade/hammer/raised.png
  site-assets/arcade/hammer/down.png
  site-assets/arcade/hammer/contact.png
  site-assets/forge-motion.css
  site-assets/forge-motion.js
  site-assets/forge-scene/workshop.jpg
  site-assets/forge-scene/smith.png
  site-assets/forge-scene/tools.png
  site-assets/forge-scene/outlook-landscape.jpg
  site-assets/forge-scene/outlook-rabbit.png
  site-assets/forge-scene/outlook-door.png
  index.html
  site-assets/dlss5.html
  site-assets/firsts.js
  site-assets/guide.html
  site-assets/guide.css
  site-assets/guide.js
  site-assets/guide-app.css
  site-assets/guide-app.js
  site-assets/guide-v2.js
  site-assets/guide-v2-icons.js
  site-assets/guide-v2.css
  site-assets/guide-launcher.css
  site-data/guide-launcher-copy.json
  site-assets/guide-desktop.css
  site-data/guide-desktop-copy.json
  site-data/guide-coordinator-notice.json
  site-data/guide-coordinator-defaults.json
  site-data/guide-notices/coordinator.ko.txt
  site-data/guide-notices/coordinator.en.txt
  site-data/guide-notices/owlv2-license.txt
  site-data/guide-notices/supertonic2-license.txt
  site-assets/fopl/idle-strip.webp
  site-assets/fopl-keyring.js
  site-assets/fopl-keyring.css
  site-assets/fopl/keyring.webp
  site-assets/guide-vr.js
  site-assets/guide-vr.css
  site-data/guide-vr-copy.json
  site-data/guide-v2-map.json
  site-data/guide-island-copy.json
  site-assets/guide-island.js
  site-assets/guide-island.css
  site-assets/guide-keyboard.js
  site-assets/guide-keyboard.css
  site-data/guide-keyboard.json
  site-data/guide-release240.json
  site-assets/guide-release240.js
  site-assets/guide-release240.css
  site-assets/guide/lupain-240.png
  site-assets/guide-vr-showcase.css
  site-assets/fopl/atlas-220.webp
  site-assets/fopl/reactions-220.webp
  site-assets/guide/launcher-220/fopl-vr.webp
  site-data/guide-v2-ui.json
  site-data/guide-v2-copy.json
  site-assets/guide/launcher/gate-portrait.jpg
  site-assets/guide/launcher/vr-tile.jpg
  site-assets/guide/launcher/retro-tile.jpg
  site-assets/guide/launcher/library-tile.jpg
  site-assets/guide/launcher/world-banner.jpg
  site-assets/guide/launcher/forge-banner.jpg
  site-assets/guide/launcher/mark.png
  site-assets/guide/try-forgeplay.jpg
  site-data/guide.json
  site-data/guide-app-map.json
  site-data/guide-ui.json
  site-data/guide-demo.json
  site-assets/guide/setup.jpg
  site-assets/guide/steam.jpg
  site-assets/guide/profiles.jpg
  site-assets/guide/vision/ultrawide-1.jpg
  site-assets/guide/vision/ultrawide-2.jpg
  why.html
  license.html
  site-assets/license-scope.css
  site-data/licenses/2.0.0/LICENSE.txt
  site-data/licenses/2.0.0/SOURCE-SCOPE.json
  site-data/licenses/2.0.0/WINE-GAME-MODE-NOTICE.txt
  site-data/licenses/2.0.0/HyPER-GAN-LICENSE.txt
  site-data/licenses/2.0.0/MODEL-BUILDING.md
  privacy.html
  support.html
  compatibility.html
  updates.html
  site.css
  site-assets/home-experience.css
  site-assets/version-posters.css
  site-assets/site-shell.css
  site-assets/page-experience.css
  site-assets/why-story.css
  locale-bootstrap.js
  site.js
  site-assets/current-release.js
  site-assets/website-compatibility.js
  site-assets/compatibility-platforms.css
  site-assets/compatibility-records.css
  site-data/compatibility-platforms.md
  site-assets/why-story.js
  compatibility.js
  announcements.js
  developer-apps.js
  site-assets/home-experience.js
  site-assets/firsts.css
  site-assets/forge-scene/neural-artisan.jpg
  site-assets/version-posters.js
  site-assets/version-posters/forgeplay-1.0.png
  site-assets/version-posters/forgeplay-1.1.png
  site-assets/version-posters/forgeplay-1.2.png
  site-assets/version-posters/forgeplay-1.3.jpg
  site-assets/version-posters/forgeplay-2.0.0.png
  site-assets/version-posters/forgeplay-2.2.0.jpg
  site-assets/version-posters/forgeplay-memory-control-preview.jpg
  site-assets/announcements/forgeplay-2-3-0-preview-poster.png
  site-assets/version-posters/forgeplay-make-it-yours-preview-v2.jpg
  site-assets/announcements/forgeplay-2-3-0-key-mapping.png
  site-assets/announcements/forgeplay-2-3-0-lost-ark.png
  site-assets/version-posters/forgeplay-vr-preview.jpg
  site-assets/version-posters/forgeplay-vm-preview.jpg
  site-assets/version-posters/forgeplay-ai-coordinator-preview.jpg
  site-assets/site-shell.js
  site-data/compatibility-games.json
  site-data/compatibility.schema.json
  site-data/website-compatibility-reports.json
  site-data/website-compatibility-reports.schema.json
  site-data/current-release.json
  site-data/current-release.schema.json
  site-data/announcements.json
  site-data/announcements-full.json
  site-assets/announcements/dlss5-before.jpg
  site-assets/announcements/dlss5-after.jpg
  site-data/announcements.schema.json
  site-data/developer-apps.json
  site-data/developer-apps.schema.json
  site-data/README.md
  site-data/why-story/ko.md
  site-data/why-story/en.md
  site-data/why-story/de.md
  site-data/why-story/es.md
  site-data/why-story/fr.md
  site-data/why-story/ja.md
  site-data/why-story/zh-Hans.md
  site-data/why-story/zh-Hant.md
  site-assets/forgeplay-favicon.png
  site-assets/forgeplay-hero.jpg
  site-assets/forgeplay-hero-3200.jpg
  site-assets/forgeplay-icon.png
  site-assets/forgeplay-manifesto.jpg
  site-assets/forgeplay-manifesto-3200.jpg
  site-assets/forgeplay-social.png
  site-assets/forgeplay-fopl-share-20261024-v2.png
  site-assets/developer-apps/hopdisk.png
  site-assets/developer-apps/bunmixer.png
  site-assets/developer-apps/latchcast.png
  site-assets/developer-apps/lorabit.png
  site-assets/developer-apps/kanindex.png
  site-assets/developer-apps/bunniki.jpg
  site-assets/developer-apps/openbooklm.jpg
  site-assets/developer-apps/seolapin.jpg
  site-assets/developer-apps/brambletread.jpg
  site-assets/developer-apps/moonwhisk-vale.jpg
  site-assets/developer-apps/majordex-appstore-20260929.png
  site-assets/developer-apps/forgekit.png
  site-assets/developer-apps/harewatch.png
  site-assets/developer-apps/warrennet.png
  site-assets/developer-apps/hazel-and-peanut.png
  site-assets/developer-apps/grayline.png
  site-assets/developer-apps/leporis-ascendant.png
  LICENSE.md
  LICENSES/ForgePlayGameMode/GAME_MODE_LICENSE_SCOPE.md
  LICENSES/ForgePlayGameMode/GAME_MODE_LICENSE_SCOPE_KO.md
  LICENSES/ForgePlayGameMode/GAME_MODE_NOTICE
  LICENSES/ForgePlayGameMode/README.md
  LICENSES/ForgePlayGameMode/DECISION_KO.md
  LICENSES/ForgePlayGameMode/GPL_COMPARISON_KO.md
  LICENSES/GPL-3.0-only.txt
  LICENSES/LGPL-2.1-or-later.txt
)
LANGS=(ko en de es fr ja zh-Hans zh-Hant)

fail() {
  printf 'error: invalid static site: %s\n' "$*" >&2
  exit 1
}

require_regular_file() {
  local path="$1"
  local link_count
  [[ -f "$path" && ! -L "$path" ]] || fail "$path must be a non-symlink regular file"
  if link_count="$(stat -f '%l' "$path" 2>/dev/null)"; then
    :
  elif link_count="$(stat -c '%h' "$path" 2>/dev/null)"; then
    :
  else
    fail "could not inspect link count for $path"
  fi
  [[ "$link_count" == "1" ]] || fail "$path must not be hardlinked"
}

require_snippet() {
  local path="$1"
  local snippet="$2"
  grep -Fq -- "$snippet" "$path" || fail "$(basename "$path") missing required text: $snippet"
}

for page in "${PAGES[@]}"; do
  require_regular_file "$ROOT_DIR/$page"
done

python3 - "$ROOT_DIR" "${LANGS[@]}" <<'PY'
import re
import sys
from pathlib import Path

root = Path(sys.argv[1])
locales = sys.argv[2:]
expected_reference_ids = {
    "crossover-95",
    "lgpl",
    "game-mode",
    "crossover-settings",
    "compatibility-database",
    "crossover-proprietary",
    "gptk-license",
    "crossover26",
}
required_terms = {
    "ForgePlay",
    "CrossOver",
    "CodeWeavers",
    "Wine",
    "Game Host",
    "GPTK",
    "D3DMetal",
    "LGPL",
}
structural_counts = None

for locale in locales:
    path = root / "site-data" / "why-story" / f"{locale}.md"
    text = path.read_text(encoding="utf-8")
    lines = text.splitlines()
    if not text.endswith("\n") or "\r" in text or "\ufffd" in text:
        raise SystemExit(f"{path}: invalid UTF-8 text normalization")
    if "[^^" in text:
        raise SystemExit(f"{path}: malformed footnote marker")
    if re.search(r"!\[[^\]]*\]\(", text):
        raise SystemExit(f"{path}: images are not supported by the note renderer")
    if re.search(r"</?[A-Za-z][^>]*>", text):
        raise SystemExit(f"{path}: raw HTML is not allowed")

    level_two = [line for line in lines if line.startswith("## ")]
    level_three = [line for line in lines if line.startswith("### ")]
    if len(level_two) != 1 or len(level_three) != 10:
        raise SystemExit(
            f"{path}: expected one title and ten full-text sections"
        )
    if len(level_three) != len(set(level_three)):
        raise SystemExit(f"{path}: duplicate section heading")

    missing_terms = sorted(term for term in required_terms if term not in text)
    if missing_terms:
        raise SystemExit(f"{path}: missing core terms: {missing_terms}")
    if not re.search(r"95\s*%", text):
        raise SystemExit(f"{path}: missing the 95 percent claim")

    definitions = re.findall(
        r"^\[\^([^\]]+)\]:\s*(\S.*)$",
        text,
        flags=re.MULTILINE,
    )
    definition_ids = [identifier for identifier, _ in definitions]
    if len(definition_ids) != len(set(definition_ids)):
        raise SystemExit(f"{path}: duplicate footnote definition")
    if set(definition_ids) != expected_reference_ids:
        raise SystemExit(
            f"{path}: footnote definitions differ from the source statement"
        )
    references = re.findall(r"\[\^([^\]]+)\](?!:)", text)
    if set(references) != expected_reference_ids:
        raise SystemExit(
            f"{path}: every source note must be cited in the full text"
        )

    links = re.findall(r"\[[^\]]+\]\(([^)]+)\)", text)
    if not links or any(not target.startswith("https://") for target in links):
        raise SystemExit(f"{path}: note links must use HTTPS")

    unsupported_blocks = [
        line
        for line in lines
        if re.match(r"^(?:# |####|\* |\+ |\d+\. |---+$)", line)
    ]
    if unsupported_blocks:
        raise SystemExit(f"{path}: unsupported Markdown block syntax")

    counts = {
        "paragraphs": sum(
            bool(line)
            and not line.startswith(("## ", "### ", "> ", "- ", "[^"))
            for line in lines
        ),
        "quotes": sum(line.startswith("> ") for line in lines),
        "listItems": sum(line.startswith("- ") for line in lines),
        "footnotes": len(definitions),
    }
    if structural_counts is None:
        structural_counts = counts
    elif counts != structural_counts:
        raise SystemExit(
            f"{path}: localized statement structure is not aligned; "
            f"expected={structural_counts} actual={counts}"
        )

english = (root / "site-data" / "why-story" / "en.md").read_text(encoding="utf-8")
for locale in locales:
    if locale == "en":
        continue
    localized = (
        root / "site-data" / "why-story" / f"{locale}.md"
    ).read_text(encoding="utf-8")
    if localized == english:
        raise SystemExit(f"why-story locale {locale} is an English fallback")
PY

python3 - "$ROOT_DIR" \
  "$ROOT_DIR/index.html" \
  "$ROOT_DIR/site-assets/dlss5.html" \
  "$ROOT_DIR/site-assets/guide.html" \
  "$ROOT_DIR/why.html" \
  "$ROOT_DIR/license.html" \
  "$ROOT_DIR/privacy.html" \
  "$ROOT_DIR/support.html" \
  "$ROOT_DIR/compatibility.html" \
  "$ROOT_DIR/updates.html" <<'PY'
import hashlib
import json
import re
import sys
from datetime import date, datetime
from html.parser import HTMLParser
from pathlib import Path
from urllib.parse import urlsplit

root = Path(sys.argv[1])
root_resolved = root.resolve()
forgeplay_icon_path = root / "site-assets" / "forgeplay-icon.png"
forgeplay_icon_hash = hashlib.sha256(forgeplay_icon_path.read_bytes()).hexdigest()
if forgeplay_icon_hash != "65a8602880ce0d14f623f81ce9aa8a1dc6c87da2ea617654e54bdbd0740511b3":
    raise SystemExit("website ForgePlay icon differs from the in-app dark appearance")
paths = [Path(value) for value in sys.argv[2:]]
parsed_pages = {}

class Parser(HTMLParser):
    def __init__(self):
        super().__init__()
        self.references = []
        self.scripts = []
        self.ids = []
        self.i18n_keys = []
        self.base_href = None
        self.navigation = []
        self.nav_depth = 0

    def handle_starttag(self, tag, attrs):
        attributes = dict(attrs)
        if tag == "div":
            if attributes.get("id") == "fp-navigation":
                self.nav_depth = 1
            elif self.nav_depth:
                self.nav_depth += 1
        if tag == "a" and self.nav_depth:
            self.navigation.append(attributes)
        if tag == "base":
            if self.base_href is not None:
                raise SystemExit("duplicate HTML base element")
            self.base_href = dict(attrs).get("href", "")
            return
        for key, value in attrs:
            if key == "id" and value:
                self.ids.append(value)
            if key in {"href", "src"} and value:
                self.references.append(value)
            if tag == "script" and key == "src" and value:
                self.scripts.append(urlsplit(value).path)
            if key in {
                "data-i18n",
                "data-i18n-aria-label",
                "data-i18n-alt",
                "data-i18n-placeholder",
            } and value:
                self.i18n_keys.append(value)

    def handle_endtag(self, tag):
        if tag == "div" and self.nav_depth:
            self.nav_depth -= 1

def parse_page(path):
    resolved = path.resolve()
    if resolved in parsed_pages:
        return parsed_pages[resolved]
    parser = Parser()
    try:
        with open(path, "r", encoding="utf-8") as handle:
            parser.feed(handle.read())
        parser.close()
        if "fp-navigation" in parser.ids:
            expected_navigation = [
                ("site-assets/dlss5.html", "dlss5"),
                ("site-assets/guide.html", "guide"),
                ("compatibility.html", "compatibility"),
                ("updates.html", "updates"), ("why.html", "why"),
                ("license.html", "license"),
                ("site-assets/supporters.html", "supporters"),
                ("support.html", "support"),
            ]
            actual_navigation = [(a.get("href"), a.get("data-nav-page")) for a in parser.navigation]
            if actual_navigation != expected_navigation:
                raise SystemExit(f"{path}: primary navigation differs from the shared eight-item order")
            if parser.navigation[1].get("data-i18n") != "shared.navGuide":
                raise SystemExit(f"{path}: guide navigation must use the shared localized label")
        if parser.base_href is not None:
            base = urlsplit(parser.base_href)
            if base.scheme or base.netloc or base.query or base.fragment or base.path.startswith("/"):
                raise SystemExit(f"{path}: HTML base must be a local site-root directory")
            if (path.parent / base.path).resolve() != root_resolved:
                raise SystemExit(f"{path}: HTML base does not resolve to the site root")
        elif path.parent.resolve() != root_resolved:
            raise SystemExit(f"{path}: nested page requires a site-root HTML base")
    except Exception as exc:
        raise SystemExit(f"{path}: HTML parse failed: {exc}")
    ids = set()
    for html_id in parser.ids:
        if html_id in ids:
            raise SystemExit(f"{path}: duplicate id: {html_id}")
        ids.add(html_id)
    parsed_pages[resolved] = (parser.references, ids, parser.i18n_keys)
    return parsed_pages[resolved]

for path in paths:
    parse_page(path)

for page_name in ("index.html", "compatibility.html"):
    parser = Parser()
    parser.feed((root / page_name).read_text(encoding="utf-8"))
    parser.close()
    shared_scripts = [
        "site-assets/current-release.js",
        "site-assets/website-compatibility.js",
        "compatibility.js",
    ]
    if page_name == "index.html":
        shared_scripts.append("site-assets/home-experience.js")
    if any(parser.scripts.count(script) != 1 for script in shared_scripts):
        raise SystemExit(f"{page_name}: shared compatibility scripts must each load exactly once")
    positions = [parser.scripts.index(script) for script in shared_scripts]
    if positions != sorted(positions):
        raise SystemExit(f"{page_name}: release and website catalog must load before their consumers")

for path in paths:
    references, _, _ = parse_page(path)
    for reference in references:
        parsed = urlsplit(reference)
        if parsed.scheme or parsed.netloc:
            if parsed.scheme.lower() != "https":
                raise SystemExit(
                    f"{path}: external references must use HTTPS: {reference}"
                )
            if (
                parsed.netloc.lower() == "github.com"
                and parsed.path.lower().startswith("/facta-leopard/forgeplay/issues")
            ):
                allowed_issue_destinations = {
                    (
                        "support.html",
                        "/facta-leopard/forgeplay/issues/new/choose",
                        "",
                    ),
                    (
                        "compatibility.html",
                        "/facta-leopard/forgeplay/issues/new",
                        "template=compatibility-report.yml",
                    ),
                    (
                        "index.html",
                        "/facta-leopard/forgeplay/issues/new",
                        "template=compatibility-report.yml",
                    ),
                }
                issue_destination = (
                    path.name,
                    parsed.path.lower(),
                    parsed.query.lower(),
                )
                if issue_destination not in allowed_issue_destinations:
                    raise SystemExit(
                        f"{path}: unexpected GitHub Issues destination: {reference}"
                    )
            continue
        target = parsed.path
        if target.startswith("/"):
            raise SystemExit(f"{path}: root-relative local reference is not allowed: {reference}")
        target_path = path if not target else root / target
        local_path = target_path.resolve()
        try:
            local_path.relative_to(root_resolved)
        except ValueError:
            raise SystemExit(f"{path}: local reference escapes project root: {reference}")
        if not local_path.exists():
            raise SystemExit(f"{path}: missing local reference target: {reference}")
        if parsed.fragment:
            if local_path.suffix.lower() != ".html":
                raise SystemExit(f"{path}: fragment reference target is not an HTML page: {reference}")
            _, target_ids, _ = parse_page(local_path)
            if local_path == (root / "updates.html").resolve():
                notices = json.loads((root / "site-data/announcements.json").read_text(encoding="utf-8"))
                target_ids.update(f"update-{item['id']}" for item in notices["announcements"])
            if parsed.fragment not in target_ids:
                raise SystemExit(f"{path}: missing fragment target #{parsed.fragment}: {reference}")

site_js = (root / "site.js").read_text(encoding="utf-8")
locale_names = ["ko", "en", "de", "es", "fr", "ja", "zh-Hans", "zh-Hant"]

# Legacy captures remain archived; the active 2.0 guide uses HTML controls only.
guide = json.loads((root / "site-data/guide.json").read_text(encoding="utf-8"))
guide_demo = json.loads((root / "site-data/guide-demo.json").read_text(encoding="utf-8"))
guide_ui = json.loads((root / "site-data/guide-ui.json").read_text(encoding="utf-8"))
guide_map = json.loads((root / "site-data/guide-app-map.json").read_text(encoding="utf-8"))
for name, data in (("guide", guide), ("guide-demo", guide_demo), ("guide-ui", guide_ui)):
    if set(data) != set(locale_names):
        raise SystemExit(f"{name}: all eight locales are required")
    for locale, values in data.items():
        if set(values) != set(data["en"]):
            raise SystemExit(f"{name}: translation keys differ in {locale}")
        for key, value in values.items():
            if key not in {"chapters", "faq"} and (not isinstance(value, str) or not value.strip()):
                raise SystemExit(f"{name}: empty text {locale}/{key}")
for locale in locale_names:
    if len(guide[locale]["chapters"]) != len(guide["en"]["chapters"]):
        raise SystemExit(f"guide: chapter count differs in {locale}")
    for chapter in guide[locale]["chapters"]:
        if not chapter.get("name") or not chapter.get("title") or len(chapter.get("points", [])) != 3:
            raise SystemExit(f"guide: incomplete chapter in {locale}")
        if any(len(point) != 2 or not all(isinstance(s, str) and s.strip() for s in point) for point in chapter["points"]):
            raise SystemExit(f"guide: incomplete point in {locale}")
    for view_id, view in guide_map["views"].items():
        if not re.fullmatch(r"[a-z]+", view_id):
            raise SystemExit("guide: invalid screenshot view identifier")
        for key in [view["title"], *view["notes"]]:
            if not guide_ui[locale].get(key):
                raise SystemExit(f"guide: missing app text {locale}/{view_id}")
        screenshot = root / "site-assets/guide/screens" / locale / f"{view_id}.jpg"
        if screenshot.is_symlink() or not screenshot.is_file():
            raise SystemExit(f"guide: missing regular screenshot {locale}/{view_id}")
        if not screenshot.read_bytes().startswith(b"\xff\xd8\xff"):
            raise SystemExit(f"guide: invalid JPEG screenshot {locale}/{view_id}")
guide_v2_ui = json.loads((root / "site-data/guide-v2-ui.json").read_text(encoding="utf-8"))
guide_v2_copy = json.loads((root / "site-data/guide-v2-copy.json").read_text(encoding="utf-8"))
guide_v2_map = json.loads((root / "site-data/guide-v2-map.json").read_text(encoding="utf-8"))
guide_release = json.loads((root / "site-data/current-release.json").read_text())
if (guide_v2_map.get("version"), guide_v2_map.get("build")) != (guide_release["marketingVersion"], guide_release["buildNumber"]):
    raise SystemExit("guide-v2: demo must identify the current release version and build")
for name, data in (("guide-v2-ui", guide_v2_ui), ("guide-v2-copy", guide_v2_copy)):
    if set(data) != set(locale_names):
        raise SystemExit(f"{name}: all eight locales required")
    for locale, values in data.items():
        if set(values) != set(data["en"]) or any(not isinstance(v, str) or not v.strip() for v in values.values()):
            raise SystemExit(f"{name}: incomplete locale {locale}")
for locale in locale_names:
    preview_label = guide_v2_copy[locale].get("previewVersion", "")
    if "{version}" not in preview_label or "{build}" not in preview_label:
        raise SystemExit(f"guide-v2: missing localized preview version {locale}")
    for key in ("lead", "pageIntro", "updateDemo"):
        if guide_release["marketingVersion"] not in guide_v2_copy[locale][key] or str(guide_release["buildNumber"]) not in guide_v2_copy[locale][key]:
            raise SystemExit(f"guide-v2: stale release version in {locale}/{key}")
    for view in guide_v2_map["views"].values():
        for key in [view["title"], *view["notes"]]:
            if not guide_v2_ui[locale].get(key):
                raise SystemExit(f"guide-v2: missing native text {locale}/{key}")
guide_v2_js = (root / "site-assets/guide-v2.js").read_text(encoding="utf-8")
for key in re.findall(r'\bC\("([^"]+)"\)', guide_v2_js):
    if key not in guide_v2_copy["en"]:
        raise SystemExit(f"guide-v2: missing explanation {key}")
guide_html = (root / "site-assets/guide.html").read_text(encoding="utf-8")
island_copy = json.loads((root / "site-data/guide-island-copy.json").read_text())
if (island_copy.get("version"), island_copy.get("build")) != (guide_release["marketingVersion"], guide_release["buildNumber"]) or set(island_copy.get("locales", [])) != set(locale_names):
    raise SystemExit("Island guide must match the current release and all eight locales")
for key, values in island_copy["strings"].items():
    if len(values) != 8 or any(not isinstance(v, str) or not v.strip() for v in values):
        raise SystemExit(f"Island guide: incomplete translation {key}")
island_js = (root / "site-assets/guide-island.js").read_text()
for api in ("innerHTML", "localStorage", "sessionStorage", "sendBeacon", "WebSocket", "getUserMedia", "setInterval"):
    if api in island_js:
        raise SystemExit(f"Island guide must remain a scoped, ephemeral simulation: {api}")
for hook in ("contextmenu", "pointercancel", "visibilitychange", "IntersectionObserver", "prefers-reduced-motion", "pagehide"):
    if hook not in island_js:
        raise SystemExit(f"Island guide must retain interaction/lifecycle support: {hook}")
vr_copy = json.loads((root / "site-data/guide-vr-copy.json").read_text(encoding="utf-8"))
if set(vr_copy["locales"]) != set(locale_names) or len(vr_copy["locales"]) != 8:
    raise SystemExit("VR guide must support all eight website languages")
for key, values in vr_copy["strings"].items():
    if len(values) != 8 or any(not isinstance(v, str) or not v.strip() for v in values):
        raise SystemExit(f"VR guide: missing translation for {key}")
    if any(set(re.findall(r'\{[a-z]+\}', v)) != set(re.findall(r'\{[a-z]+\}', values[0])) for v in values):
        raise SystemExit(f"VR guide: inconsistent placeholders for {key}")
    if re.search(r'[\u3040-\u30ff]', values[0]):
        raise SystemExit(f"VR guide: unexpected Japanese text in Korean {key}")
for name in ["guide-vr.css?v=20261002-1", "guide-vr.js?v=20261014-221", "guide-v2.js?v=20261101-250", "guide-vr-showcase.css?v=20261012-1", "guide-island.js?v=20261101-250", "guide-island.css?v=20261014-221", "guide-v2-icons.js?v=20261012-3", "guide-launcher.css?v=20261003-fopl1", "guide-desktop.css?v=20261006-1", "why-story.js?v=20261001-reader1"]:
    if name not in guide_html:
        raise SystemExit(f"VR guide: missing current asset {name}")
if 'guide-v2.css?v=20260929-palette1' not in guide_html:
    raise SystemExit("Mac guide must use the updated native palette stylesheet")
mac_guide_css = (root / "site-assets/guide-v2.css").read_text().lower()
for color in ['#12100e','#1d1915','#29221c','#e6a264','#24160b','#f4ebdd','#bbae9e','#3c3229',
              '#f2ede5','#fcf8f2','#e9e0d5','#a9501b','#30261e','#716252','#d9cdbe']:
    if color not in mac_guide_css:
        raise SystemExit(f"Mac guide missing current native palette color {color}")
vr_js = (root / "site-assets/guide-vr.js").read_text(encoding="utf-8")
if any(api in vr_js for api in ("innerHTML", "fetch(", "localStorage", "sessionStorage", "showOpenFilePicker", "getUserMedia", "navigator.", "WebSocket", "setInterval", "setTimeout", "sendBeacon")):
    raise SystemExit("VR guide must remain local UI simulation with no device, storage or networking APIs")
if "if(['retro','console'].includes(id)){show(tileLabel(id),L('development'));return;}" not in guide_v2_js:
    raise SystemExit("Current launcher must retain development status for Old Game and ConSole Game")
if "if(id==='vr'){enterSurface('vr');render(true);return;}" not in guide_v2_js:
    raise SystemExit("VR entry must open the compact web simulation")
for contract in ("island.setMode(expanded?'expanded':'compact',false)", "else if(surface!=='mac')enterSurface('mac')", "const showVR=()=>{enterSurface('vr');", "home:goHome"):
    if contract not in guide_v2_js:
        raise SystemExit(f"Feature entry must start compact while internal tabs retain their size: {contract}")
if "'collapseAll'" not in island_js or "⌃⌃" in island_js:
    raise SystemExit("Fully fold control must use the code-native double-chevron symbol")
launcher_copy = json.loads((root / "site-data/guide-launcher-copy.json").read_text())
if launcher_copy["strings"]["diagnosticsTile"][:2] != ["포플과 대화(문제진단)", "Talk to Fopl (Diagnostics)"]:
    raise SystemExit("Launcher diagnostics tile must use the final Fopl conversation label")
if launcher_copy["strings"]["captionDiagnostics"][:2] != ["사용법 · 로그 분석", "Help · log analysis"]:
    raise SystemExit("Launcher diagnostics caption must describe help and log analysis")
if launcher_copy["strings"]["oneClickUpdate"][:2] != ["Lupain 루팡", "Lupain"]:
    raise SystemExit("The retained updates route must display Lupain, not an updater")
if "const openUpdates = () => release240.open('lupain');" not in guide_v2_js:
    raise SystemExit("The former update entry must open the released Lupain demo")
if "['updates','network',null,null]" not in guide_v2_js or "updateScenario" in guide_v2_js:
    raise SystemExit("Lupain must replace the obsolete updater placeholder")
release240 = json.loads((root / "site-data/guide-release240.json").read_text())
assert len(release240['palettes']) == 100
assert [style['id'] for style in release240['palettes']] == list(range(1, 101))
assert release240['locales'] == launcher_copy['locales']
for values in release240['strings'].values():
    assert len(values) == 8 and all(isinstance(v, str) and v.strip() for v in values)
desktop_copy = json.loads((root / "site-data/guide-desktop-copy.json").read_text())
if desktop_copy["locales"] != launcher_copy["locales"]:
    raise SystemExit("Desktop guide requires the same eight locales")
for key, values in desktop_copy["strings"].items():
    if len(values) != 8 or any(not isinstance(v, str) or not v.strip() for v in values):
        raise SystemExit(f"Missing desktop translation: {key}")
    if re.search(r'[\u3040-\u30ff]', values[0]):
        raise SystemExit(f"Unexpected Japanese in Korean desktop text: {key}")
public_notice = json.loads((root / "site-data/guide-coordinator-notice.json").read_text())
if set(public_notice) != {"schemaVersion", "asOf", "restrictedGames"} or not all(isinstance(n, str) and n.strip() for n in public_notice["restrictedGames"]):
    raise SystemExit("Coordinator web notice must contain only public game names and notice metadata")
coordinator_defaults = json.loads((root / "site-data/guide-coordinator-defaults.json").read_text())
if set(coordinator_defaults) != {"schemaVersion", "instructions", "targets"} or coordinator_defaults["schemaVersion"] != 1:
    raise SystemExit("Coordinator demo defaults must expose only public editor text and targets")
if set(coordinator_defaults["instructions"]) != {"ko", "en"} or any(not isinstance(v, str) or not 0 < len(v) <= 1500 for v in coordinator_defaults["instructions"].values()):
    raise SystemExit("Coordinator demo instructions require Korean/English and the app's character limit")
if len(coordinator_defaults["targets"]) != 5 or any(not isinstance(v, str) or not v.strip() for v in coordinator_defaults["targets"]):
    raise SystemExit("Coordinator demo requires the five public default targets")
desktop_css = (root / "site-assets/guide-desktop.css").read_text().lower()
for color in ['#e7d5ba','#dfc7a6','#efe0c9','#e3cbaa','#883a15','#604d3a','#c5ac8a']:
    if color not in desktop_css:
        raise SystemExit(f"Desktop guide missing current native color {color}")
if set(launcher_copy["locales"]) != set(locale_names) or len(launcher_copy["locales"]) != 8:
    raise SystemExit("Launcher guide requires eight locales")
for key, values in launcher_copy["strings"].items():
    if len(values) != 8 or any(not isinstance(v, str) or not v.strip() for v in values):
        raise SystemExit(f"Missing launcher translation: {key}")
for name in ["mac", "vr", "old-game", "console-game", "compatibility", "like", "sponsor", "diagnostics", "license", "updates", "left-portrait", "bottom-left", "bottom-right"]:
    if not (root / f"site-assets/guide/launcher-current/fopl-{name}.webp").is_file():
        raise SystemExit(f"Missing approved Fopl launcher art: {name}")
for name in ["creator-apps-tile", "why-forgeplay-tile", "brand"]:
    for theme in ["light", "dark"]:
        if not (root / f"site-assets/guide/launcher-current/{name}-{theme}.webp").is_file():
            raise SystemExit(f"Missing launcher theme artwork: {name}/{theme}")
if 'data-guide2-text="previewVersion"' not in guide_html or "2.0.0 (6)" in guide_v2_js:
    raise SystemExit("guide-v2: visible demo version must use the release metadata")
if "data-guide-v2" not in guide_html or "data-guide-app " in guide_html or "guide/screens/" in guide_html or "1.3.1" in guide_html:
    raise SystemExit("guide-v2: active page must use the 2.0 web experience, not legacy captures")
if any(api in guide_v2_js for api in ("innerHTML", "localStorage", "showOpenFilePicker", "getUserMedia", "sendBeacon", "XMLHttpRequest")):
    raise SystemExit("guide-v2: unsafe or persistent simulation API")
markers = []
for match in re.finditer(
    r'^\s{4}(?:"(zh-Hans|zh-Hant)"|(ko|en|de|es|fr|ja)):\s*\{$',
    site_js,
    flags=re.MULTILINE,
):
    markers.append((match.group(1) or match.group(2), match.start(), match.end()))

if sorted(locale for locale, _, _ in markers) != sorted(locale_names):
    raise SystemExit("site.js must define exactly the eight supported locale objects")

translation_keys = {}
translation_values = {}
for index, (locale, _, start) in enumerate(markers):
    end = markers[index + 1][1] if index + 1 < len(markers) else site_js.index(
        "const message",
        start,
    )
    entries = re.findall(
        r'^\s{6}"([^"]+)":\s*"((?:[^"\\]|\\.)*)",?$',
        site_js[start:end],
        flags=re.MULTILINE,
    )
    keys = [key for key, _ in entries]
    if len(keys) != len(set(keys)):
        raise SystemExit(f"site.js has duplicate translation keys for {locale}")
    translation_keys[locale] = set(keys)
    translation_values[locale] = dict(entries)

english_keys = translation_keys["en"]
if len(english_keys) < 175:
    raise SystemExit("site.js English locale is unexpectedly incomplete")
for locale in locale_names:
    missing = english_keys - translation_keys[locale]
    extra = translation_keys[locale] - english_keys
    if missing or extra:
        raise SystemExit(
            f"site.js locale {locale} differs from English; "
            f"missing={sorted(missing)} extra={sorted(extra)}"
        )

retired_keys = {
    "home.whyKo",
    "home.whyEn",
    "home.license1Title",
    "home.license1Body",
    "home.license2Tag",
    "home.license2Title",
    "home.license2Body",
    "home.license3Tag",
    "home.license3Title",
    "home.license3Body",
    "home.licenseManifest",
    "home.licenseScope",
    "home.licenseFootnote",
    "home.gameModeCheck",
    "privacy.languages",
    "support.languages",
}
present_retired_keys = retired_keys & english_keys
if present_retired_keys:
    raise SystemExit(
        f"site.js still contains retired translation keys: "
        f"{sorted(present_retired_keys)}"
    )

required_localized_keys = {
    "developerApps.count",
    "developerApps.countOne",
    "developerApps.projectCount",
    "developerApps.projectCountOne",
    "home.worldFirstRouteGameMode",
    "home.sponsorMark",
    "license.mastheadLabel",
    "license.mastheadAria",
    "license.mastheadScope",
    "license.filesLabel",
    "compat.logLabel",
}
missing_localized_keys = required_localized_keys - english_keys
if missing_localized_keys:
    raise SystemExit(
        f"site.js is missing localized presentation keys: "
        f"{sorted(missing_localized_keys)}"
    )

expected_game_mode_navigation = {
    "ko": "게임 모드",
    "ja": "ゲームモード",
    "zh-Hans": "游戏模式",
    "zh-Hant": "遊戲模式",
    "de": "Spielmodus",
    "es": "Modo Juego",
    "fr": "Mode Jeu",
}
for locale, expected in expected_game_mode_navigation.items():
    actual = translation_values[locale].get("shared.navGameMode")
    if actual != expected:
        raise SystemExit(
            f"site.js locale {locale} must use the localized Apple Game Mode "
            f"term {expected!r}; found {actual!r}"
        )
    locale_start = next(start for name, start, _ in markers if name == locale)
    locale_index = next(
        index for index, (name, _, _) in enumerate(markers) if name == locale
    )
    locale_end = (
        markers[locale_index + 1][1]
        if locale_index + 1 < len(markers)
        else site_js.index("const message", locale_start)
    )
    locale_block = site_js[locale_start:locale_end]
    if re.search(r"Game Mode|GAME MODE|Game-Mode|GAME-MODE", locale_block):
        raise SystemExit(
            f"site.js locale {locale} contains an untranslated Game Mode term"
        )

used_keys = set()
for path in paths:
    _, _, keys = parse_page(path)
    used_keys.update(keys)
missing_used_keys = used_keys - english_keys
if missing_used_keys:
    raise SystemExit(f"HTML uses missing translation keys: {sorted(missing_used_keys)}")

database_path = root / "site-data" / "compatibility-games.json"
schema_path = root / "site-data" / "compatibility.schema.json"
try:
    database = json.loads(database_path.read_text(encoding="utf-8"))
    schema = json.loads(schema_path.read_text(encoding="utf-8"))
except (OSError, json.JSONDecodeError) as exc:
    raise SystemExit(f"compatibility JSON is invalid: {exc}")

if database.get("schemaVersion") != 3:
    raise SystemExit("published compatibility database schemaVersion must be 3")
if schema.get("$schema") != "https://json-schema.org/draft/2020-12/schema":
    raise SystemExit("compatibility schema must use JSON Schema draft 2020-12")
if schema.get("properties", {}).get("schemaVersion", {}).get("const") != 3:
    raise SystemExit("compatibility schema must require schemaVersion 3")
revision_schema = schema.get("properties", {}).get("revision", {})
if revision_schema.get("type") != "integer" or revision_schema.get("minimum") != 0 or revision_schema.get("maximum") != 9007199254740991:
    raise SystemExit("compatibility revision schema must use the safe integer range")
report_properties = schema.get("$defs", {}).get("report", {}).get("properties", {})
platform_values = ["steam", "battlenet", "epic", "stove", "exe", "vr", "unknown"]
if report_properties.get("launchPlatform", {}).get("enum") != platform_values or "launchPlatform" not in schema["$defs"]["report"]["required"]:
    raise SystemExit("schema 3 must require the seven launch-platform values")
for version_field in ("forgePlayVersion", "gameVersion"):
    version_types = report_properties.get(version_field, {}).get("type", [])
    if not (
        isinstance(version_types, list)
        and {"string", "null"}.issubset(version_types)
    ):
        raise SystemExit(
            f"compatibility report {version_field} must support a string or null"
        )
test_profile_reference_schema = (
    schema.get("$defs", {})
    .get("report", {})
    .get("properties", {})
    .get("testProfileId", {})
)
test_profile_reference_options = test_profile_reference_schema.get("anyOf", [])
if not (
    any(option.get("$ref") == "#/$defs/identifier" for option in test_profile_reference_options)
    and any(option.get("type") == "null" for option in test_profile_reference_options)
):
    raise SystemExit("compatibility reports must support an explicitly unreported device")
unified_memory_schema = (
    schema.get("$defs", {})
    .get("testProfile", {})
    .get("properties", {})
    .get("unifiedMemoryGB", {})
)
unified_memory_types = unified_memory_schema.get("type", [])
if not (
    isinstance(unified_memory_types, list)
    and {"integer", "null"}.issubset(unified_memory_types)
):
    raise SystemExit("compatibility profiles must support unreported unified memory")

game_titles_schema = schema.get("$defs", {}).get("gameTitles", {})
if not {"en", "ko"}.issubset(set(game_titles_schema.get("required", []))):
    raise SystemExit("compatibility game titles must require English and Korean")
if (
    game_titles_schema.get("properties", {})
    .get("ko", {})
    .get("pattern")
    != "[가-힣]"
):
    raise SystemExit("compatibility Korean game titles must require Hangul")

identifier_pattern = re.compile(r"^[a-z0-9]+(?:-[a-z0-9]+)*$")
allowed_statuses = {"playable", "testing", "blocked", "unknown"}
allowed_sources = {"project-test", "github-issue", "community-report"}
allowed_blockers = {
    "anti-cheat",
    "launcher",
    "graphics",
    "runtime",
    "security-module",
    "unknown",
    None,
}

def require_object_shape(item, required, allowed, label):
    if not isinstance(item, dict):
        raise SystemExit(f"{label} must be an object")
    missing = required - item.keys()
    extra = item.keys() - allowed
    if missing or extra:
        raise SystemExit(
            f"{label} has invalid fields; missing={sorted(missing)} "
            f"extra={sorted(extra)}"
        )

def parse_iso_date(value, label):
    if not isinstance(value, str):
        raise SystemExit(f"{label} must be an ISO date")
    try:
        parsed = date.fromisoformat(value)
    except ValueError as exc:
        raise SystemExit(f"{label} must be an ISO date: {exc}")
    if parsed.isoformat() != value:
        raise SystemExit(f"{label} must use YYYY-MM-DD format")
    return parsed

def index_unique(items, collection_name):
    indexed = {}
    for item in items:
        identifier = item.get("id") if isinstance(item, dict) else None
        if (
            not isinstance(identifier, str)
            or not identifier_pattern.fullmatch(identifier)
        ):
            raise SystemExit(f"{collection_name} contains an invalid id")
        if identifier in indexed:
            raise SystemExit(f"{collection_name} contains duplicate id: {identifier}")
        indexed[identifier] = item
    return indexed

def validate_compatibility_database(candidate):
    require_object_shape(
        candidate,
        {"schemaVersion", "updatedAt", "testProfiles", "games", "reports"},
        {"$schema", "schemaVersion", "updatedAt", "revision", "testProfiles", "games", "reports"},
        "compatibility database",
    )
    if type(candidate.get("schemaVersion")) is not int or candidate["schemaVersion"] not in (2, 3):
        raise SystemExit("unsupported compatibility database schemaVersion")
    if "revision" in candidate and (candidate["schemaVersion"] != 3
            or type(candidate["revision"]) is not int or not 0 <= candidate["revision"] <= 9007199254740991):
        raise SystemExit("schema-3 revision must be an integer in 0...9007199254740991")

    updated_at = parse_iso_date(
        candidate.get("updatedAt"),
        "compatibility database updatedAt",
    )
    profiles = candidate.get("testProfiles")
    games = candidate.get("games")
    reports = candidate.get("reports")
    if not all(
        isinstance(collection, list)
        for collection in (profiles, games, reports)
    ):
        raise SystemExit("compatibility database collections must be arrays")
    if not games or not reports:
        raise SystemExit("compatibility database must include games and reports")

    profile_by_id = index_unique(profiles, "testProfiles")
    game_by_id = index_unique(games, "games")
    report_by_id = index_unique(reports, "reports")

    for profile_id, profile in profile_by_id.items():
        require_object_shape(
            profile,
            {"id", "platform", "chip", "unifiedMemoryGB", "macOSVersion"},
            {"id", "platform", "chip", "unifiedMemoryGB", "macOSVersion"},
            f"profile {profile_id}",
        )
        if not all(
            isinstance(profile.get(field), str) and profile[field].strip()
            for field in ("platform", "chip")
        ):
            raise SystemExit(f"profile {profile_id} has invalid platform or chip")
        memory = profile.get("unifiedMemoryGB")
        if memory is not None and (
            isinstance(memory, bool)
            or not isinstance(memory, int)
            or memory < 1
        ):
            raise SystemExit(f"profile {profile_id} has invalid unified memory")
        macos_version = profile.get("macOSVersion")
        if macos_version is not None and (
            not isinstance(macos_version, str) or not macos_version.strip()
        ):
            raise SystemExit(f"profile {profile_id} has invalid macOS version")

    for game_id, game in game_by_id.items():
        require_object_shape(
            game,
            {"id", "titles"},
            {"id", "titles"},
            f"game {game_id}",
        )
        titles = game.get("titles")
        if not isinstance(titles, dict) or not all(
            isinstance(titles.get(locale), str) and titles[locale].strip()
            for locale in ("en", "ko")
        ):
            raise SystemExit(
                f"game {game_id} must include non-empty English and Korean titles"
            )
        if not all(
            isinstance(value, str) and value.strip()
            for value in titles.values()
        ):
            raise SystemExit(f"game {game_id} contains an invalid localized title")
        if not re.search(r"[가-힣]", titles["ko"]):
            raise SystemExit(
                f"game {game_id} Korean title must contain Hangul"
            )

    reported_game_ids = set()
    platform_fields = {"launchPlatform"} if candidate["schemaVersion"] == 3 else set()
    for report_id, report in report_by_id.items():
        require_object_shape(
            report,
            {
                "id",
                "gameId",
                "testProfileId",
                "status",
                "source",
                "testedAt",
                "notes",
                "blocker",
            } | platform_fields,
            {
                "id",
                "gameId",
                "testProfileId",
                "status",
                "source",
                "reporter",
                "forgePlayVersion",
                "gameVersion",
                "testedAt",
                "notes",
                "blocker",
            } | platform_fields,
            f"report {report_id}",
        )
        if platform_fields and report.get("launchPlatform") not in platform_values:
            raise SystemExit(f"report {report_id} must identify one supported launch platform")
        game_id = report.get("gameId")
        if game_id not in game_by_id:
            raise SystemExit(f"report {report_id} references an unknown game")
        reported_game_ids.add(game_id)

        test_profile_id = report.get("testProfileId")
        if test_profile_id is not None and test_profile_id not in profile_by_id:
            raise SystemExit(
                f"report {report_id} references an unknown test profile"
            )
        status = report.get("status")
        if status not in allowed_statuses:
            raise SystemExit(f"report {report_id} has an invalid status")
        source = report.get("source")
        if source not in allowed_sources:
            raise SystemExit(f"report {report_id} has an invalid source")
        reporter = report.get("reporter")
        if reporter is not None and (
            not isinstance(reporter, str) or not reporter.strip()
        ):
            raise SystemExit(f"report {report_id} has an invalid reporter")
        if source != "project-test" and not reporter:
            raise SystemExit(
                f"report {report_id} must attribute a non-project source"
            )

        for version_field in ("forgePlayVersion", "gameVersion"):
            version = report.get(version_field)
            if version is not None and (
                not isinstance(version, str) or not version.strip()
            ):
                raise SystemExit(
                    f"report {report_id} has an invalid {version_field}"
                )

        blocker = report.get("blocker")
        if blocker not in allowed_blockers:
            raise SystemExit(f"report {report_id} has an invalid blocker")
        if status == "playable" and blocker is not None:
            raise SystemExit(f"playable report {report_id} cannot have a blocker")
        if status == "blocked" and blocker is None:
            raise SystemExit(f"blocked report {report_id} must include a blocker")

        tested_at = report.get("testedAt")
        if tested_at is not None:
            tested_date = parse_iso_date(
                tested_at,
                f"report {report_id} testedAt",
            )
            if tested_date > updated_at:
                raise SystemExit(
                    f"report {report_id} is newer than database updatedAt"
                )

        notes = report.get("notes")
        if notes is not None and (
            not isinstance(notes, dict)
            or not all(
                isinstance(notes.get(locale), str) and notes[locale].strip()
                for locale in locale_names
            )
        ):
            raise SystemExit(
                f"report {report_id} notes must cover all eight site locales"
            )
        if notes:
            # Only the source links explicitly requested for each report are public.
            approved_source_urls = {
                "the-witcher-3-github-46-20261014": [
                    "https://github.com/Facta-Leopard/ForgePlay/issues/46#issuecomment-6214346559"
                ],
                "legend-of-mortal-github-71-20261026": [
                    "https://github.com/Facta-Leopard/ForgePlay/issues/71",
                    "https://github.com/Facta-Leopard/ForgePlay/issues/71#issuecomment-6406568231"
                ],
                "heroes-vow-three-kingdoms-github-71-20261026": [
                    "https://github.com/Facta-Leopard/ForgePlay/issues/71",
                    "https://github.com/Facta-Leopard/ForgePlay/issues/71#issuecomment-6406731133"
                ]
            }.get(report_id, [])
            for note in notes.values():
                source_urls = re.findall(r"https?://(?:www\.)?github\.com(?:/[^\s]*|(?=\s|$))", note, re.I)
                if source_urls != approved_source_urls:
                    raise SystemExit(f"report {report_id}: unapproved GitHub source URL in public compatibility notes")

    unreported_games = game_by_id.keys() - reported_game_ids
    if unreported_games:
        raise SystemExit(
            f"compatibility database contains games without reports: "
            f"{sorted(unreported_games)}"
        )

validate_compatibility_database(database)

# Website-only reports extend the display model, never the app's public payload.
website_reports_path = root / "site-data" / "website-compatibility-reports.json"
website_schema_path = root / "site-data" / "website-compatibility-reports.schema.json"
try:
    website_reports = json.loads(website_reports_path.read_text(encoding="utf-8"))
    website_schema = json.loads(website_schema_path.read_text(encoding="utf-8"))
except (OSError, json.JSONDecodeError) as exc:
    raise SystemExit(f"website compatibility JSON is invalid: {exc}")

website_required_fields = {"$schema", "schemaVersion", "updatedAt", "testProfiles", "reports"}
website_fields = website_required_fields | {"notePatches"}
if website_schema.get("$schema") != "https://json-schema.org/draft/2020-12/schema":
    raise SystemExit("website compatibility schema must use JSON Schema draft 2020-12")
if website_schema.get("type") != "object" or website_schema.get("additionalProperties") is not False:
    raise SystemExit("website compatibility schema must reject unknown root fields")
if set(website_schema.get("required", [])) != website_required_fields:
    raise SystemExit("website compatibility schema must require its complete field contract")
website_properties = website_schema.get("properties", {})
if set(website_properties) != website_fields:
    raise SystemExit("website compatibility schema fields differ from the website-only contract")
if website_properties.get("$schema", {}).get("const") != "./website-compatibility-reports.schema.json":
    raise SystemExit("website compatibility schema must bind its own schema reference")
if website_properties.get("schemaVersion", {}).get("const") != 3:
    raise SystemExit("website compatibility schema must require schemaVersion 3")
website_date_schema = website_properties.get("updatedAt", {})
if website_date_schema.get("type") != "string" or website_date_schema.get("format") != "date":
    raise SystemExit("website compatibility schema must require an ISO date")
for collection in ("testProfiles", "reports"):
    if website_properties.get(collection, {}).get("type") != "array":
        raise SystemExit(f"website compatibility schema {collection} must be an array")
if website_properties["testProfiles"].get("items", {}).get("$ref") != "./compatibility.schema.json#/$defs/testProfile":
    raise SystemExit("website compatibility profiles must reuse the base profile schema")
note_patch_schema = website_properties.get("notePatches", {})
if note_patch_schema.get("type") != "array":
    raise SystemExit("website compatibility notePatches must be an array")
website_report_rules = website_properties["reports"].get("items", {}).get("allOf", [])
if len(website_report_rules) != 2 or website_report_rules[0].get("$ref") != "./compatibility.schema.json#/$defs/report":
    raise SystemExit("website compatibility reports must reuse the base report schema")
website_report_extension = website_report_rules[1]
if set(website_report_extension.get("required", [])) != {"forgePlayVersion", "gameVersion", "reporter"}:
    raise SystemExit("website compatibility reports must explicitly include version and attribution fields")
website_report_properties = website_report_extension.get("properties", {})
if website_report_properties.get("source", {}).get("const") != "community-report":
    raise SystemExit("website compatibility reports must identify community sources")
website_note_schema = website_report_properties.get("notes", {})
if (
    website_note_schema.get("type") != "object"
    or website_note_schema.get("additionalProperties") is not False
    or set(website_note_schema.get("required", [])) != set(locale_names)
    or set(website_note_schema.get("properties", {})) != set(locale_names)
    or any(
        rule.get("type") != "string" or rule.get("minLength") != 1
        for rule in website_note_schema.get("properties", {}).values()
    )
):
    raise SystemExit("website compatibility notes schema must require all eight non-empty locales")

def validate_website_compatibility_reports(candidate, base):
    require_object_shape(candidate, website_required_fields, website_fields, "website compatibility reports")
    if candidate.get("$schema") != "./website-compatibility-reports.schema.json":
        raise SystemExit("website compatibility reports reference the wrong schema")
    expected_version = 3 if base.get("schemaVersion") == 3 else 1
    if type(candidate.get("schemaVersion")) is not int or candidate["schemaVersion"] != expected_version:
        raise SystemExit("website compatibility reports schemaVersion must match the base generation")
    updated_at = parse_iso_date(candidate.get("updatedAt"), "website compatibility reports updatedAt")
    if not all(isinstance(candidate.get(key), list) for key in ("testProfiles", "reports")):
        raise SystemExit("website compatibility report collections must be arrays")
    note_patches = candidate.get("notePatches", [])
    if not isinstance(note_patches, list):
        raise SystemExit("website compatibility notePatches must be an array")
    base_report_ids = {report.get("id") for report in base.get("reports", [])}
    seen_note_patch_ids = set()
    for patch in note_patches:
        if (
            not isinstance(patch, dict)
            or set(patch) != {"reportId", "notes"}
            or not isinstance(patch.get("reportId"), str)
            or patch["reportId"] in seen_note_patch_ids
            or patch["reportId"] not in base_report_ids
        ):
            raise SystemExit("website compatibility note patch has an invalid or duplicate target")
        seen_note_patch_ids.add(patch["reportId"])
        notes = patch.get("notes")
        if not isinstance(notes, dict) or set(notes) != set(locale_names) or not all(
            isinstance(note, str) and note.strip() for note in notes.values()
        ):
            raise SystemExit("website compatibility note patches must cover all eight locales")
    for report in candidate["reports"]:
        if not isinstance(report, dict):
            raise SystemExit("website compatibility report must be an object")
        if not {"forgePlayVersion", "gameVersion", "reporter"}.issubset(report):
            raise SystemExit("website compatibility report is missing version or attribution fields")
        if report.get("source") != "community-report":
            raise SystemExit("website compatibility report must identify a community source")
        notes = report.get("notes")
        if (
            not isinstance(notes, dict)
            or set(notes) != set(locale_names)
            or not all(isinstance(note, str) and note.strip() for note in notes.values())
        ):
            raise SystemExit("website compatibility report notes must cover exactly all eight locales")
        if report.get("testedAt") is not None and parse_iso_date(
            report["testedAt"], "website compatibility report testedAt"
        ) > updated_at:
            raise SystemExit("website compatibility report is newer than its own updatedAt")

    # Concatenation deliberately leaves collisions intact so the existing
    # validator rejects duplicate IDs, invalid references, and malformed rows.
    patched_reports = []
    note_patches_by_id = {patch["reportId"]: patch for patch in note_patches}
    for report in base["reports"]:
        patch = note_patches_by_id.get(report.get("id"))
        if not patch:
            patched_reports.append(report)
            continue
        patched_report = dict(report)
        original_notes = report.get("notes") or {}
        patched_report["notes"] = {
            locale: "\n\n".join(
                value for value in (original_notes.get(locale), patch["notes"][locale])
                if value
            )
            for locale in locale_names
        }
        patched_reports.append(patched_report)
    merged = {
        **base,
        "updatedAt": max(base["updatedAt"], candidate["updatedAt"]),
        "testProfiles": [*base["testProfiles"], *candidate["testProfiles"]],
        "reports": [*patched_reports, *candidate["reports"]],
    }
    validate_compatibility_database(merged)

validate_website_compatibility_reports(website_reports, database)

validate_website_compatibility_reports({
    **website_reports,
    "testProfiles": [],
    "reports": [],
}, database)

# A minimal future database must pass without changing this verifier. This
# guards the compatibility pipeline against content-specific hardcoding.
validate_compatibility_database({
    "$schema": "./compatibility.schema.json",
    "schemaVersion": 2,
    "updatedAt": "2099-01-02",
    "testProfiles": [
        {
            "id": "apple-silicon-future-chip",
            "platform": "Apple Silicon Mac",
            "chip": "Future Chip",
            "unifiedMemoryGB": None,
            "macOSVersion": None,
        }
    ],
    "games": [
        {
            "id": "future-test-game",
            "titles": {
                "en": "Future Test Game",
                "ko": "미래 테스트 게임",
            },
        }
    ],
    "reports": [
        {
            "id": "future-test-game-community-report",
            "gameId": "future-test-game",
            "testProfileId": "apple-silicon-future-chip",
            "status": "playable",
            "source": "community-report",
            "reporter": "future-reporter",
            "forgePlayVersion": "vFuture",
            "gameVersion": None,
            "testedAt": "2099-01-02",
            "notes": None,
            "blocker": None,
        }
    ],
})

current_release_path = root / "site-data" / "current-release.json"
current_release_schema_path = root / "site-data" / "current-release.schema.json"
try:
    current_release = json.loads(current_release_path.read_text(encoding="utf-8"))
    current_release_schema = json.loads(
        current_release_schema_path.read_text(encoding="utf-8")
    )
except (OSError, json.JSONDecodeError) as exc:
    raise SystemExit(f"current release JSON is invalid: {exc}")

current_release_fields = {
    "$schema",
    "schemaVersion",
    "product",
    "channel",
    "marketingVersion",
    "buildNumber",
    "releaseTag",
    "publishedAt",
    "minimumMacOSVersion",
    "releaseURL",
    "download",
}
if current_release_schema.get("$schema") != "https://json-schema.org/draft/2020-12/schema":
    raise SystemExit("current release schema must use JSON Schema draft 2020-12")
if current_release_schema.get("additionalProperties") is not False:
    raise SystemExit("current release schema must reject unknown top-level fields")
if set(current_release_schema.get("required", [])) != current_release_fields:
    raise SystemExit("current release schema must require the complete field contract")
if set(current_release_schema.get("properties", {})) != current_release_fields:
    raise SystemExit("current release schema fields differ from the consumer contract")
current_release_properties = current_release_schema["properties"]
if current_release_properties.get("schemaVersion", {}).get("const") != 1:
    raise SystemExit("current release schema must require schemaVersion 1")
if current_release_properties.get("product", {}).get("const") != "ForgePlay":
    raise SystemExit("current release schema must bind the ForgePlay product")
if current_release_properties.get("channel", {}).get("const") != "stable":
    raise SystemExit("current release schema must bind the stable channel")
if current_release_properties.get("download", {}).get("$ref") != "#/$defs/download":
    raise SystemExit("current release schema must use the shared download definition")
current_release_download_schema = current_release_schema.get("$defs", {}).get("download", {})
current_release_download_fields = {"assetName", "url", "sha256", "byteSize"}
if current_release_download_schema.get("additionalProperties") is not False:
    raise SystemExit("current release download schema must reject unknown fields")
if set(current_release_download_schema.get("required", [])) != current_release_download_fields:
    raise SystemExit("current release download schema must require every field")
if set(current_release_download_schema.get("properties", {})) != current_release_download_fields:
    raise SystemExit("current release download schema fields differ from the contract")

release_version_pattern = re.compile(r"^[0-9]+(?:\.[0-9]+){1,2}$")
release_tag_pattern = re.compile(
    r"^v[0-9]+\.[0-9]+\.[0-9]+(?:[-+][0-9A-Za-z.-]+)?$"
)
release_asset_pattern = re.compile(r"^[A-Za-z0-9][A-Za-z0-9._+-]*$")
release_sha256_pattern = re.compile(r"^[0-9a-f]{64}$")
release_utc_pattern = re.compile(
    r"^\d{4}-\d{2}-\d{2}T\d{2}:\d{2}:\d{2}(?:\.\d+)?Z$"
)

def require_exact_github_release_url(value, expected_path, label):
    if not isinstance(value, str):
        raise SystemExit(f"{label} must be an HTTPS GitHub URL")
    parsed = urlsplit(value)
    if (
        parsed.scheme != "https"
        or parsed.hostname != "github.com"
        or parsed.port is not None
        or parsed.username is not None
        or parsed.password is not None
        or parsed.query
        or parsed.fragment
        or parsed.path != expected_path
    ):
        raise SystemExit(f"{label} is outside the trusted ForgePlay release path")

def normalized_release_version(value):
    components = [int(component) for component in value.split(".")]
    return tuple((components + [0, 0, 0])[:3])

def validate_current_release(candidate):
    require_object_shape(
        candidate,
        current_release_fields,
        current_release_fields,
        "current release manifest",
    )
    if candidate.get("$schema") != "./current-release.schema.json":
        raise SystemExit("current release manifest references the wrong schema")
    if candidate.get("schemaVersion") != 1:
        raise SystemExit("current release manifest schemaVersion must be 1")
    if candidate.get("product") != "ForgePlay":
        raise SystemExit("current release manifest product must be ForgePlay")
    if candidate.get("channel") != "stable":
        raise SystemExit("current release manifest channel must be stable")

    marketing_version = candidate.get("marketingVersion")
    if not isinstance(marketing_version, str) or not release_version_pattern.fullmatch(
        marketing_version
    ):
        raise SystemExit("current release marketingVersion is invalid")
    build_number = candidate.get("buildNumber")
    if isinstance(build_number, bool) or not isinstance(build_number, int) or build_number < 1:
        raise SystemExit("current release buildNumber must be a positive integer")
    release_tag = candidate.get("releaseTag")
    if not isinstance(release_tag, str) or not release_tag_pattern.fullmatch(release_tag):
        raise SystemExit("current release releaseTag is invalid")
    tag_version = re.split(r"[-+]", release_tag[1:], maxsplit=1)[0]
    if normalized_release_version(marketing_version) != normalized_release_version(tag_version):
        raise SystemExit("current release marketingVersion and releaseTag disagree")

    published_at = candidate.get("publishedAt")
    if not isinstance(published_at, str) or not release_utc_pattern.fullmatch(published_at):
        raise SystemExit("current release publishedAt must be an ISO 8601 UTC timestamp")
    try:
        parsed_published_at = datetime.fromisoformat(
            published_at.removesuffix("Z") + "+00:00"
        )
    except ValueError as exc:
        raise SystemExit(f"current release publishedAt is invalid: {exc}")
    if parsed_published_at.utcoffset() is None:
        raise SystemExit("current release publishedAt must include a UTC offset")

    minimum_macos = candidate.get("minimumMacOSVersion")
    if not isinstance(minimum_macos, str) or not release_version_pattern.fullmatch(
        minimum_macos
    ):
        raise SystemExit("current release minimumMacOSVersion is invalid")

    download = candidate.get("download")
    require_object_shape(
        download,
        current_release_download_fields,
        current_release_download_fields,
        "current release download",
    )
    asset_name = download.get("assetName")
    if not isinstance(asset_name, str) or not release_asset_pattern.fullmatch(asset_name):
        raise SystemExit("current release download assetName is invalid")
    require_exact_github_release_url(
        candidate.get("releaseURL"),
        f"/Facta-Leopard/ForgePlay/releases/tag/{release_tag}",
        "current release releaseURL",
    )
    require_exact_github_release_url(
        download.get("url"),
        f"/Facta-Leopard/ForgePlay/releases/download/{release_tag}/{asset_name}",
        "current release download URL",
    )
    sha256 = download.get("sha256")
    if not isinstance(sha256, str) or not release_sha256_pattern.fullmatch(sha256):
        raise SystemExit("current release download sha256 is invalid")
    byte_size = download.get("byteSize")
    if isinstance(byte_size, bool) or not isinstance(byte_size, int) or byte_size < 1:
        raise SystemExit("current release download byteSize must be a positive integer")

validate_current_release(current_release)

# A future release must validate without teaching the verifier a specific app
# version. This prevents the update source from becoming another hardcoded UI.
validate_current_release({
    "$schema": "./current-release.schema.json",
    "schemaVersion": 1,
    "product": "ForgePlay",
    "channel": "stable",
    "marketingVersion": "9.7",
    "buildNumber": 42,
    "releaseTag": "v9.7.0",
    "publishedAt": "2099-01-02T03:04:05Z",
    "minimumMacOSVersion": "26.1",
    "releaseURL": "https://github.com/Facta-Leopard/ForgePlay/releases/tag/v9.7.0",
    "download": {
        "assetName": "ForgePlay-9.7-42.dmg",
        "url": "https://github.com/Facta-Leopard/ForgePlay/releases/download/v9.7.0/ForgePlay-9.7-42.dmg",
        "sha256": "0" * 64,
        "byteSize": 123456,
    },
})

announcements_index_path = root / "site-data" / "announcements.json"
announcements_path = root / "site-data" / "announcements-full.json"
announcements_schema_path = root / "site-data" / "announcements.schema.json"
try:
    announcement_database = json.loads(announcements_path.read_text(encoding="utf-8"))
    announcement_schema = json.loads(announcements_schema_path.read_text(encoding="utf-8"))
except (OSError, json.JSONDecodeError) as exc:
    raise SystemExit(f"announcements JSON is invalid: {exc}")

if announcement_database.get("schemaVersion") != 2:
    raise SystemExit("announcements database schemaVersion must be 2")
if announcement_schema.get("$schema") != "https://json-schema.org/draft/2020-12/schema":
    raise SystemExit("announcements schema must use JSON Schema draft 2020-12")
if announcement_schema.get("properties", {}).get("schemaVersion", {}).get("const") != 2:
    raise SystemExit("announcements schema must require schemaVersion 2")
paragraph_list_schema = announcement_schema.get("$defs", {}).get("paragraphList", {})
if (
    paragraph_list_schema.get("type") != "array"
    or paragraph_list_schema.get("minItems") != 1
    or paragraph_list_schema.get("items", {}).get("type") != "string"
):
    raise SystemExit("announcements schema must define non-empty paragraph lists")
announcement_item_schema = announcement_schema.get("$defs", {}).get("announcement", {})
if set(
    announcement_item_schema.get("properties", {})
    .get("type", {})
    .get("enum", [])
) != {"project", "release"}:
    raise SystemExit("announcements schema must allow only project and release notices")
if (
    announcement_item_schema.get("properties", {})
    .get("paragraphs", {})
    .get("$ref")
    != "#/$defs/localizedParagraphs"
):
    raise SystemExit("announcements schema must bind localized notice paragraphs")

announcements = announcement_database.get("announcements")
if not isinstance(announcements, list) or not announcements:
    raise SystemExit("announcements database must contain at least one announcement")

announcement_updated_at = parse_iso_date(
    announcement_database.get("updatedAt"),
    "announcements database updatedAt",
)
announcement_ids = set()
for announcement in announcements:
    identifier = announcement.get("id") if isinstance(announcement, dict) else None
    if not isinstance(identifier, str) or not identifier or identifier in announcement_ids:
        raise SystemExit(f"announcements database contains an invalid or duplicate id: {identifier}")
    announcement_ids.add(identifier)
    require_object_shape(
        announcement,
        {"id", "type", "publishedAt", "featured", "titles", "summaries", "href"},
        {"id", "type", "publishedAt", "featured", "titles", "summaries", "paragraphs", "images", "video", "action", "actions", "href"},
        f"announcement {identifier}",
    )
    if announcement.get("type") not in {"project", "release"}:
        raise SystemExit(f"announcement {identifier} has an invalid type")
    if not isinstance(announcement.get("featured"), bool):
        raise SystemExit(f"announcement {identifier} featured must be a boolean")
    published_at = parse_iso_date(
        announcement.get("publishedAt"),
        f"announcement {identifier} publishedAt",
    )
    if published_at > announcement_updated_at:
        raise SystemExit(f"announcement {identifier} is newer than database updatedAt")
    href = announcement.get("href")
    if not isinstance(href, str) or not href.strip():
        raise SystemExit(f"announcement {identifier} has an invalid destination")
    parsed_href = urlsplit(href)
    if parsed_href.scheme or parsed_href.netloc:
        if parsed_href.scheme != "https":
            raise SystemExit(
                f"announcement {identifier} external destination must use HTTPS"
            )
        if (
            parsed_href.netloc.lower() == "github.com"
            and parsed_href.path.lower().startswith("/facta-leopard/forgeplay/issues")
        ):
            raise SystemExit(
                f"announcement {identifier} must not use GitHub Issues as its detail link"
            )
    else:
        if parsed_href.path.startswith("/"):
            raise SystemExit(
                f"announcement {identifier} destination must be relative to the site"
            )
        announcement_target = (root / (parsed_href.path or "updates.html")).resolve()
        try:
            announcement_target.relative_to(root_resolved)
        except ValueError:
            raise SystemExit(
                f"announcement {identifier} destination escapes the project root"
            )
        if not announcement_target.is_file():
            raise SystemExit(
                f"announcement {identifier} destination does not exist: {href}"
            )
        expected_dynamic_fragment = f"update-{identifier}"
        if parsed_href.fragment == expected_dynamic_fragment:
            if announcement_target != (root / "updates.html").resolve():
                raise SystemExit(
                    f"announcement {identifier} detail anchor must target updates.html"
                )
        elif parsed_href.fragment:
            if announcement_target.suffix.lower() != ".html":
                raise SystemExit(
                    f"announcement {identifier} fragment target is not an HTML page"
                )
            _, announcement_target_ids, _ = parse_page(announcement_target)
            if parsed_href.fragment not in announcement_target_ids:
                raise SystemExit(
                    f"announcement {identifier} has a missing fragment target: {href}"
                )
    if href.split("?", 1)[0].split("#", 1)[0] == "compatibility.html":
        raise SystemExit(
            "routine compatibility database changes must not become project notices"
        )
    for field in ("titles", "summaries"):
        values = announcement.get(field)
        if not isinstance(values, dict) or set(values) != set(locale_names):
            raise SystemExit(f"announcement {identifier} {field} must contain all eight locales")
        if not all(isinstance(value, str) and value.strip() for value in values.values()):
            raise SystemExit(f"announcement {identifier} {field} contains an empty translation")

    if "images" in announcement:
        images = announcement["images"]
        if not isinstance(images, list) or not images:
            raise SystemExit(f"announcement {identifier}: images must be a non-empty list")
        for asset in images:
            require_object_shape(asset, {"src", "caption"}, {"src", "caption", "alt", "width", "height", "afterParagraph", "locales"}, f"announcement {identifier} image")
            if "locales" in asset and (not isinstance(asset["locales"], list) or not asset["locales"] or len(set(asset["locales"])) != len(asset["locales"]) or not set(asset["locales"]) <= set(locale_names)):
                raise SystemExit(f"announcement {identifier}: invalid image locales")
            src = asset["src"]
            if not isinstance(src, str) or not re.fullmatch(r"site-assets/announcements/[a-z0-9-]+\.(jpg|png|gif)", src):
                raise SystemExit(f"announcement {identifier}: invalid image path")
            image = root / src
            signatures = {".png": (b"\x89PNG\r\n\x1a\n",), ".jpg": (b"\xff\xd8\xff",), ".gif": (b"GIF87a", b"GIF89a")}
            if image.is_symlink() or not image.is_file() or not image.read_bytes().startswith(signatures[image.suffix]):
                raise SystemExit(f"announcement {identifier}: missing or invalid image")
            captions = asset["caption"]
            if not isinstance(captions, dict) or set(captions) != set(locale_names) or not all(isinstance(v, str) and v.strip() for v in captions.values()):
                raise SystemExit(f"announcement {identifier}: image captions must cover eight locales")
            if "alt" in asset and (set(asset["alt"]) != set(locale_names) or not all(isinstance(v,str) and v.strip() for v in asset["alt"].values())):
                raise SystemExit(f"announcement {identifier}: image alternatives must cover eight locales")
            if "afterParagraph" in asset:
                after = asset["afterParagraph"]
                count = len(announcement.get("paragraphs", {}).get("en", []))
                if type(after) is not int or not 0 <= after < count:
                    raise SystemExit(f"announcement {identifier}: invalid inline image position")
                if any(type(asset.get(key)) is not int or asset[key] < 1 for key in ("width", "height")):
                    raise SystemExit(f"announcement {identifier}: inline images need dimensions")
                if src.endswith(".png"):
                    import struct
                    if struct.unpack('>II', image.read_bytes()[16:24]) != (asset["width"],asset["height"]):
                        raise SystemExit(f"announcement {identifier}: incorrect PNG dimensions")
                elif src.endswith(".gif"):
                    import struct
                    if struct.unpack('<HH', image.read_bytes()[6:10]) != (asset["width"],asset["height"]):
                        raise SystemExit(f"announcement {identifier}: incorrect GIF dimensions")
    paragraphs = announcement.get("paragraphs")
    if paragraphs is not None:
        expected_detail_href = f"updates.html#update-{identifier}"
        if href != expected_detail_href:
            raise SystemExit(
                f"announcement {identifier} with full text must link to "
                f"its internal detail card: {expected_detail_href}"
            )
        if not isinstance(paragraphs, dict) or set(paragraphs) != set(locale_names):
            raise SystemExit(
                f"announcement {identifier} paragraphs must contain all eight locales"
            )
        paragraph_counts = set()
        for localized_paragraphs in paragraphs.values():
            if (
                not isinstance(localized_paragraphs, list)
                or not localized_paragraphs
                or not all(
                    isinstance(paragraph, str) and paragraph.strip()
                    for paragraph in localized_paragraphs
                )
            ):
                raise SystemExit(
                    f"announcement {identifier} contains invalid localized paragraphs"
                )
            paragraph_counts.add(len(localized_paragraphs))
        if len(paragraph_counts) != 1:
            raise SystemExit(
                f"announcement {identifier} paragraph structure differs by locale"
            )
    if "video" in announcement:
        video = announcement["video"]
        fields = {"youtubeId", "title", "poster", "afterParagraph"}
        require_object_shape(video, fields, fields, f"announcement {identifier} video")
        if not isinstance(video["youtubeId"], str) or not re.fullmatch(r"[A-Za-z0-9_-]{11}", video["youtubeId"]):
            raise SystemExit(f"announcement {identifier}: invalid YouTube video ID")
        if not isinstance(video["title"], str) or not video["title"].strip():
            raise SystemExit(f"announcement {identifier}: video title is required")
        poster = video["poster"]
        if not isinstance(poster, str) or not re.fullmatch(r"site-assets/announcements/[a-z0-9-]+\.(jpg|png)", poster) or not (root / poster).is_file():
            raise SystemExit(f"announcement {identifier}: missing approved video poster")
        if type(video["afterParagraph"]) is not int or not 0 <= video["afterParagraph"] < len((paragraphs or {}).get("en", [])):
            raise SystemExit(f"announcement {identifier}: invalid video position")
    extra_actions = announcement.get("actions", [])
    if not isinstance(extra_actions, list) or ("actions" in announcement and not 1 <= len(extra_actions) <= 3):
        raise SystemExit(f"announcement {identifier}: invalid action list")
    for action in ([announcement["action"]] if "action" in announcement else []) + extra_actions:
        fields = {"href", "label", "accessibilityLabel", "afterParagraph"}
        require_object_shape(action, fields, fields, f"announcement {identifier} action")
        download_action = re.fullmatch(r"https://github\.com/Facta-Leopard/ForgePlay/releases/download/v([0-9]+\.[0-9]+\.[0-9]+)/ForgePlay-\1-[0-9]+\.dmg", action["href"])
        if action["href"] not in {"https://github.com/Facta-Leopard/ForgePlay/issues", "site-assets/guide.html", "https://facta-leopard.github.io/ForgePlayVP/", "https://store.steampowered.com/subscriber_agreement/", "https://github.com/Sikarugir-App/Sikarugir", "updates.html#update-forgeplay-2-1-0-released", "updates.html#update-forgeplay-graphics-optimization-research", "https://x.com/asha_shar/status/2110083127741702241", "https://github.com/Facta-Leopard/ForgePlay/releases/tag/v2.3.0", "https://support.apple.com/en-us/149521", "https://www.microsoft.com/en-us/security/blog/2026/10/30/inside-malicious-claude-code-branded-cursor-extension-persistent-ssh-backdoor/", "https://apps.apple.com/us/app/forgeplayvp/id6821667893"} and not download_action:
            raise SystemExit("announcement action must target an approved project, source reference or version-matched release DMG")
        for key in ("label", "accessibilityLabel"):
            if not isinstance(action[key],dict) or set(action[key]) != set(locale_names) or not all(isinstance(v,str) and v.strip() for v in action[key].values()):
                raise SystemExit(f"announcement {identifier}: action labels require eight locales")
        after = action["afterParagraph"]
        if type(after) is not int or not 0 <= after < len((paragraphs or {}).get("en", [])):
            raise SystemExit(f"announcement {identifier}: invalid action position")

if announcements_index_path.stat().st_size > 512_000:
    raise SystemExit("announcement feed exceeds the launcher's existing download size limit")
index_database = json.loads(announcements_index_path.read_text(encoding="utf-8"))
index_fields = ("id", "type", "publishedAt", "featured", "titles", "summaries", "href")
expected_index = {key: value for key, value in announcement_database.items() if key != "announcements"}
expected_index["announcements"] = [{key: item[key] for key in index_fields} for item in announcements]
if index_database != expected_index or len(announcements) > 200:
    raise SystemExit("launcher announcement index differs from full website content")

featured_announcements = [
    announcement for announcement in announcements
    if announcement.get("featured") is True
]
if len(featured_announcements) != 1:
    raise SystemExit("announcements database must contain exactly one featured homepage notice")

developer_apps_path = root / "site-data" / "developer-apps.json"
developer_apps_schema_path = root / "site-data" / "developer-apps.schema.json"
try:
    developer_apps_database = json.loads(developer_apps_path.read_text(encoding="utf-8"))
    developer_apps_schema = json.loads(developer_apps_schema_path.read_text(encoding="utf-8"))
except (OSError, json.JSONDecodeError) as exc:
    raise SystemExit(f"developer app catalog JSON is invalid: {exc}")

if developer_apps_database.get("schemaVersion") != 2:
    raise SystemExit("developer app catalog schemaVersion must be 2")
if developer_apps_schema.get("$schema") != "https://json-schema.org/draft/2020-12/schema":
    raise SystemExit("developer app schema must use JSON Schema draft 2020-12")
if developer_apps_database.get("sourceRevision") != (
    "7b2734bbae93717d48aaaf509e234dc5d6a27131"
):
    raise SystemExit("developer app catalog must identify the reviewed shared catalog blob")

developer_apps = developer_apps_database.get("apps")
if not isinstance(developer_apps, list):
    raise SystemExit("developer app catalog apps must be an array")

expected_developer_app_ids = {
    "forgeplay",
    "hasenbau",
    "majordex",
    "hopdisk",
    "bunmixer",
    "latchcast",
    "lorabit",
    "kanindex",
    "bunniki",
    "openbooklm",
    "seolapin",
    "brambletread",
    "moonwhisk-vale",
    "forgeplayvp",
}
developer_app_ids = set()
platform_counts = {"mac": 0, "ipad": 0, "iphone": 0, "vision": 0}
for app in developer_apps:
    identifier = app.get("id") if isinstance(app, dict) else None
    if not isinstance(identifier, str) or not identifier or identifier in developer_app_ids:
        raise SystemExit(f"developer app catalog contains an invalid or duplicate id: {identifier}")
    developer_app_ids.add(identifier)
    platform = app.get("platform")
    if platform not in platform_counts:
        raise SystemExit(f"developer app {identifier} has an invalid platform")
    platform_counts[platform] += 1
    summaries = app.get("summaries")
    if not isinstance(summaries, dict) or set(summaries) != set(locale_names):
        raise SystemExit(f"developer app {identifier} summaries must contain all eight locales")
    if not all(isinstance(value, str) and value.strip() for value in summaries.values()):
        raise SystemExit(f"developer app {identifier} contains an empty summary translation")
    app_store_id = app.get("appStoreID")
    href = app.get("href")
    if identifier == "forgeplay":
        if app_store_id is not None or href != "index.html":
            raise SystemExit("ForgePlay developer catalog entry must link to the homepage")
    else:
        if not isinstance(app_store_id, str) or not app_store_id.isdigit():
            raise SystemExit(f"developer app {identifier} has an invalid App Store ID")
        if not isinstance(href, str) or not re.fullmatch(
            rf"https://apps\.apple\.com/us/app/[a-z0-9-]+/id{re.escape(app_store_id)}",
            href,
        ):
            raise SystemExit(f"developer app {identifier} has an invalid App Store URL")
    artwork = app.get("artwork")
    if not isinstance(artwork, str) or not artwork.startswith("site-assets/"):
        raise SystemExit(f"developer app {identifier} has an invalid artwork path")
    artwork_path = (root / artwork).resolve()
    try:
        artwork_path.relative_to(root_resolved)
    except ValueError:
        raise SystemExit(f"developer app {identifier} artwork escapes the project root")
    if not artwork_path.is_file() or artwork_path.is_symlink():
        raise SystemExit(f"developer app {identifier} artwork is missing or unsafe")
    if identifier == "hasenbau":
        if summaries["ko"] != "건축학도를 위한 건축구조 원리학습" or summaries["en"] != "Understand Building Structures":
            raise SystemExit("HasenBau must display its verified App Store subtitle")
        if (app.get("name"), platform, app.get("kind"), app_store_id, href, artwork) != (
            "HasenBau", "ipad", "app", "6818912190",
            "https://apps.apple.com/us/app/hasenbau/id6818912190",
            "site-assets/developer-apps/hasenbau.png",
        ):
            raise SystemExit("HasenBau must use its released iPad App Store identity")
        if app.get("supportedLanguages") != ["en", "ko"] or app.get("appleSiliconMacCompatible") is not True:
            raise SystemExit("HasenBau must use the App Store language and Apple Silicon Mac availability metadata")
        if hashlib.sha256(artwork_path.read_bytes()).hexdigest() != "f9ce4d8c87802e89df8d0e727b9ac87ff0bc3c7f8884bd110bb86c436809bede":
            raise SystemExit("HasenBau must retain the approved user-provided icon")
    if identifier == "majordex":
        if (app.get("name"), platform, app_store_id, href, artwork) != (
            "MajorDex", "mac", "6806726163",
            "https://apps.apple.com/us/app/majordex/id6806726163",
            "site-assets/developer-apps/majordex-appstore-20260929.png",
        ):
            raise SystemExit("MajorDex must use its released Mac App Store identity")
        if hashlib.sha256(artwork_path.read_bytes()).hexdigest() != (
            "d154b6e69baa117d5f7862e1d3169a4374981ef2b890ef43b94a661d15c1d49e"
        ):
            raise SystemExit("MajorDex artwork differs from the verified official App Store icon")

if developer_app_ids != expected_developer_app_ids:
    raise SystemExit("developer app catalog does not match the in-app catalog")
if platform_counts != {"mac": 7, "ipad": 4, "iphone": 2, "vision": 1}:
    raise SystemExit(f"developer app platform counts are invalid: {platform_counts}")
if [app["id"] for app in developer_apps[:2]] != ["forgeplay", "majordex"]:
    raise SystemExit("MajorDex must be the first App Store app after ForgePlay")

development_projects = developer_apps_database.get("inDevelopment")
if not isinstance(development_projects, list):
    raise SystemExit("developer app catalog inDevelopment must be an array")

expected_development_projects = {
    "lapivelle": ("Lapivelle", "ipad", "app"),
    "forgekit": ("ForgeKit", "mac", "app"),
    "harewatch": ("HareWatch", "mac", "utility"),
    "warrennet": ("WarrenNet", "mac", "utility"),
    "leporis-ascendant": ("Leporis Ascendant", "ipad", "game"),
    "hazel-and-peanut": ("Hazel&Peanut", "iphone", "game"),
    "grayline": ("GrayLine", "iphone", "game"),
}
expected_project_homepages = {
    "forgekit": "https://facta-leopard.github.io/ForgeKit/",
}
expected_development_artwork_hashes = {
    "lapivelle": "5baabc51653932f12f513c53e54180335ae8d1f505af9d0799579193be497757",
    "forgekit": "03e6dfc77bf72e442ed85e036997ca340ec00d8e22636d7c9f7117e6b35461c9",
    "harewatch": "6f73ec849436bdeb91398ed7b1b76cd67e2cec3d4782fbfc5de475d73afd5cd0",
    "warrennet": "11ee5bf49f59cd1578644432c167b6b693cef90c910677af908dde93bb5a79d8",
    "hazel-and-peanut": "328158bc8681ee6b2d5731e914f39fe8897b57408fc7bdd6b24d764cf1837063",
    "grayline": "e711d6fc39786b8650cdadd876c4a785425c18717bde78589400c5d38d3d6f88",
    "leporis-ascendant": "a17ebfcb31b77fc57e8a53f230d62c1d8d02cf7d4600d1a873fd7704aea27215",
}
development_ids = set()
development_projection = {}
development_platform_counts = {"mac": 0, "ipad": 0, "iphone": 0}
for project in development_projects:
    identifier = project.get("id") if isinstance(project, dict) else None
    if not isinstance(identifier, str) or not identifier or identifier in development_ids:
        raise SystemExit(
            f"developer project catalog contains an invalid or duplicate id: {identifier}"
        )
    development_ids.add(identifier)
    platform = project.get("platform")
    if platform not in development_platform_counts:
        raise SystemExit(f"developer project {identifier} has an invalid platform")
    development_platform_counts[platform] += 1
    kind = project.get("kind")
    if kind not in {"app", "utility", "game"}:
        raise SystemExit(f"developer project {identifier} has an invalid kind")
    development_projection[identifier] = (project.get("name"), platform, kind)
    if project.get("href") != expected_project_homepages.get(identifier):
        raise SystemExit(f"developer project {identifier} has an unexpected homepage URL")
    summaries = project.get("summaries")
    if identifier in {"lapivelle", "hasenbau"} and "summaries" in project:
        raise SystemExit(f"developer project {identifier} must not include a description")
    if identifier in {"leporis-ascendant", "hazel-and-peanut", "grayline"} and summaries is None:
        raise SystemExit(f"developer game {identifier} requires a localized introduction")
    if summaries is not None:
        if not isinstance(summaries, dict) or set(summaries) != set(locale_names):
            raise SystemExit(
                f"developer project {identifier} summaries must contain all eight locales"
            )
        if not all(isinstance(value, str) and value.strip() for value in summaries.values()):
            raise SystemExit(
                f"developer project {identifier} contains an empty summary translation"
            )
    artwork = project.get("artwork")
    if not isinstance(artwork, str) or not artwork.startswith(
        "site-assets/developer-apps/"
    ):
        raise SystemExit(f"developer project {identifier} has an invalid artwork path")
    artwork_path = (root / artwork).resolve()
    try:
        artwork_path.relative_to(root_resolved)
    except ValueError:
        raise SystemExit(f"developer project {identifier} artwork escapes the project root")
    if not artwork_path.is_file() or artwork_path.is_symlink():
        raise SystemExit(f"developer project {identifier} artwork is missing or unsafe")
    artwork_hash = hashlib.sha256(artwork_path.read_bytes()).hexdigest()
    if artwork_hash != expected_development_artwork_hashes.get(identifier):
        raise SystemExit(
            f"developer project {identifier} artwork differs from its approved asset"
        )

if development_ids != set(expected_development_projects):
    raise SystemExit("developer projects do not match the approved website catalog")
if development_projection != expected_development_projects:
    raise SystemExit("developer project names, platforms, or kinds differ from approved metadata")
if development_platform_counts != {"mac": 3, "ipad": 2, "iphone": 2}:
    raise SystemExit(
        f"developer project platform counts are invalid: {development_platform_counts}"
    )

# Published legacy Swift sources describe their historical release, not the current catalog.
# The canonical pre-publication export check validates the current Packages/CreatorApps
# source, all translations, website mappings, and sourceRevision together.
PY

for html in index.html why.html license.html privacy.html support.html compatibility.html updates.html; do
  require_snippet "$ROOT_DIR/$html" '<html lang="en">'
  require_snippet "$ROOT_DIR/$html" 'src="locale-bootstrap.js?v=20260729-14"'
  if [[ "$html" == "compatibility.html" ]]; then
    require_snippet "$ROOT_DIR/$html" 'href="site.css?v=20260811-22"'
  elif [[ "$html" == "updates.html" ]]; then
    require_snippet "$ROOT_DIR/$html" 'href="site.css?v=20260821-1"'
  elif [[ "$html" == "index.html" ]]; then
    require_snippet "$ROOT_DIR/$html" 'href="site.css?v=20260821-2"'
  else
    require_snippet "$ROOT_DIR/$html" 'href="site.css?v=20260729-14"'
  fi
  if [[ "$html" == "license.html" || "$html" == "site-assets/dlss5.html" ]]; then
    require_snippet "$ROOT_DIR/$html" 'src="site.js?v=20261101-release250"'
  elif [[ "$html" == "index.html" ]]; then
    require_snippet "$ROOT_DIR/$html" 'src="site.js?v=20261101-release250"'
  else
    require_snippet "$ROOT_DIR/$html" 'src="site.js?v=20261101-release250"'
  fi
  require_snippet "$ROOT_DIR/$html" 'site-assets/site-shell.css?v=20260905-7'
  require_snippet "$ROOT_DIR/$html" 'site-assets/site-shell.js?v=20261001-fopl1'
  if [[ "$html" != "index.html" ]]; then
    require_snippet "$ROOT_DIR/$html" 'site-assets/page-experience.css?v=20260905-7'
  fi
  require_snippet "$ROOT_DIR/$html" 'data-language-select'
  require_snippet "$ROOT_DIR/$html" 'site-assets/forgeplay-icon.png?v=20260821-dark-1'
  require_snippet "$ROOT_DIR/$html" 'target="_blank" rel="noopener noreferrer"'
  require_snippet "$ROOT_DIR/$html" 'href="https://github.com/Facta-Leopard/ForgePlay/releases/latest"'
  require_snippet "$ROOT_DIR/$html" 'href="https://github.com/Facta-Leopard/ForgePlay/tree/main"'
  require_snippet "$ROOT_DIR/$html" 'data-i18n="shared.navSource"'
  if grep -Fq 'gall.dcinside.com' "$ROOT_DIR/$html" || \
     grep -Fq 'data-i18n="shared.navCommunity"' "$ROOT_DIR/$html"; then
    fail "$html must not contain the retired DCInside navigation link"
  fi
done

require_snippet "$ROOT_DIR/site-assets/dlss5.html" 'id="game-mode"'
require_snippet "$ROOT_DIR/site-assets/dlss5.html" 'id="difference"'
require_snippet "$ROOT_DIR/index.html" 'data-i18n="firsts.homeLink"'
if grep -Eq 'class="fp-feature-section"|data-feature-tab' "$ROOT_DIR/index.html"; then
  fail "Game Mode explanation must live on the world-firsts page, not the homepage"
fi
require_snippet "$ROOT_DIR/site-assets/dlss5.html" 'data-feature-tab="0"'
require_snippet "$ROOT_DIR/site-assets/dlss5.html" 'class="fp-firsts-jump"'
require_snippet "$ROOT_DIR/site-assets/firsts.js" 'redirectLegacySection'
require_snippet "$ROOT_DIR/site-assets/dlss5.html" 'id="dlss5-evidence"'
require_snippet "$ROOT_DIR/index.html" 'data-i18n="firsts.badge"'
require_snippet "$ROOT_DIR/index.html" 'THREE WORLD FIRSTS*'
require_snippet "$ROOT_DIR/index.html" 'data-i18n="coordinatorFirst.homeClaim"'
require_snippet "$ROOT_DIR/site-assets/dlss5.html" 'id="ai-coordinator"'
require_snippet "$ROOT_DIR/site-assets/dlss5.html" 'id="coordinator-evidence"'
require_snippet "$ROOT_DIR/site-assets/dlss5.html" 'data-i18n="coordinatorFirst.scope"'
require_snippet "$ROOT_DIR/site-assets/dlss5.html" 'data-i18n="coordinatorFirst.frameInput"'
require_snippet "$ROOT_DIR/site-assets/dlss5.html" 'ForgePlay-Mac-2.1.0-7-OpenSource.tar.gz'
require_snippet "$ROOT_DIR/site-assets/dlss5.html" 'data-i18n="firsts.step2Title"'
require_snippet "$ROOT_DIR/site-assets/dlss5.html" 'datetime="2026-09-19T10:16:04Z"'
require_snippet "$ROOT_DIR/site-assets/dlss5.html" 'datetime="2026-09-19T14:35:00Z"'
require_snippet "$ROOT_DIR/site-assets/dlss5.html" 'data-close-evidence'
require_snippet "$ROOT_DIR/site-assets/dlss5.html" 'updates.html#update-next-update-golden-gate-dlss5'
if grep -Eq 'dlss5-(before|after)\.jpg|fp-neural-compare' "$ROOT_DIR/site-assets/dlss5.html"; then
  fail "DLSS5 detail page must link to the historical comparison instead of duplicating its images"
fi
require_snippet "$ROOT_DIR/site-assets/dlss5.html" 'data-page="dlss5"'
require_snippet "$ROOT_DIR/site-assets/dlss5.html" 'src="site-assets/firsts.js?v=20260928-2"'
require_snippet "$ROOT_DIR/index.html" 'src="site-assets/firsts.js?v=20260928-2"'
require_snippet "$ROOT_DIR/index.html" 'id="release"'
if grep -Fq 'data-vision-experience' "$ROOT_DIR/index.html"; then
  fail "Vision Pro experience belongs in the user guide, not the homepage"
fi
require_snippet "$ROOT_DIR/site-assets/guide.html" 'data-vision-experience'
require_snippet "$ROOT_DIR/site-assets/guide.html" 'data-demo-text="visionWarning"'
require_snippet "$ROOT_DIR/site-assets/dlss5.html" 'CPU + GPU'
require_snippet "$ROOT_DIR/site-assets/dlss5.html" 'Bluetooth sampling rate'
require_snippet "$ROOT_DIR/site-assets/dlss5.html" 'href="https://support.apple.com/105118"'
require_snippet "$ROOT_DIR/index.html" 'macOS 27 or later · Rosetta required'
require_snippet "$ROOT_DIR/site-assets/dlss5.html" 'Use ForgePlay-2.5.0-13-OpenSource.tar.gz attached to the 2.5.0 (Build 13) release.'
require_snippet "$ROOT_DIR/site-assets/dlss5.html" 'data-i18n="home.sourceLink">Download 2.5.0 corresponding source ↗'
require_snippet "$ROOT_DIR/index.html" 'href="why.html"'
require_snippet "$ROOT_DIR/index.html" 'href="license.html"'
require_snippet "$ROOT_DIR/index.html" 'CURRENT STABLE RELEASE'
require_snippet "$ROOT_DIR/index.html" 'data-current-release-status-summary'
require_snippet "$ROOT_DIR/index.html" 'data-current-release-label'
require_snippet "$ROOT_DIR/index.html" 'data-current-release-status'
require_snippet "$ROOT_DIR/index.html" 'data-current-release-download'
require_snippet "$ROOT_DIR/index.html" 'data-current-release-download-label'
require_snippet "$ROOT_DIR/index.html" 'data-current-release-link'
require_snippet "$ROOT_DIR/index.html" 'src="site-assets/current-release.js?v=20260905-7"'
require_snippet "$ROOT_DIR/index.html" 'src="site-assets/website-compatibility.js?v=20261024-note-links"'
require_snippet "$ROOT_DIR/index.html" 'site-assets/home-experience.css?v=20261005-report'
python3 - "$ROOT_DIR/index.html" <<'HOME_REPORT'
from html.parser import HTMLParser
from pathlib import Path
import sys
class ReportLink(HTMLParser):
    in_library = False
    found = 0
    def handle_starttag(self, tag, attrs):
        attrs = dict(attrs)
        if tag == "section":
            self.in_library = attrs.get("id") == "library"
        if self.in_library and tag == "a" and attrs.get("data-i18n") == "compat.reportButton":
            assert attrs.get("href") == "https://github.com/facta-leopard/ForgePlay/issues/new?template=compatibility-report.yml"
            assert attrs.get("target") == "_blank"
            assert {"noopener", "noreferrer"}.issubset(attrs.get("rel", "").split())
            self.found += 1
    def handle_endtag(self, tag):
        if tag == "section":
            self.in_library = False
parser = ReportLink()
parser.feed(Path(sys.argv[1]).read_text())
assert parser.found == 1, "Homepage compatibility section must have one localized report-form link"
HOME_REPORT
require_snippet "$ROOT_DIR/index.html" 'src="site-assets/home-experience.js?v=20261019-game-groups"'
require_snippet "$ROOT_DIR/index.html" 'data-release-download'
require_snippet "$ROOT_DIR/index.html" 'data-i18n="home.releaseNotesButton"'
for html in index.html why.html license.html privacy.html support.html compatibility.html updates.html site-assets/guide.html site-assets/dlss5.html site-assets/supporters.html; do
  require_snippet "$ROOT_DIR/$html" 'data-nav-page="dlss5"'
  require_snippet "$ROOT_DIR/$html" 'data-i18n="shared.navFirsts"'
  if grep -Fq 'href="index.html#game-mode"' "$ROOT_DIR/$html"; then
    fail "$html must use the combined world-firsts navigation"
  fi
  require_snippet "$ROOT_DIR/$html" 'property="og:image" content="https://facta-leopard.github.io/ForgePlay/site-assets/forgeplay-fopl-share-20261024-v2.png"'
  require_snippet "$ROOT_DIR/$html" 'property="og:image:width" content="1254"'
  require_snippet "$ROOT_DIR/$html" 'property="og:image:height" content="1254"'
  require_snippet "$ROOT_DIR/$html" 'property="og:image:alt" content="Fopl standing on the ForgePlay emblem"'
  require_snippet "$ROOT_DIR/$html" 'name="twitter:card" content="summary"'
  require_snippet "$ROOT_DIR/$html" 'name="twitter:image" content="https://facta-leopard.github.io/ForgePlay/site-assets/forgeplay-fopl-share-20261024-v2.png"'
  require_snippet "$ROOT_DIR/$html" 'name="twitter:image:alt" content="Fopl standing on the ForgePlay emblem"'
  if grep -Eq 'site-assets/(forgeplay-social\.png|forgeplay-icon\.png\?v=20260927-share1)' "$ROOT_DIR/$html"; then
    fail "$html must use Fopl standing on the emblem for social previews"
  fi
done
python3 - "$ROOT_DIR/site-assets/forgeplay-fopl-share-20261024-v2.png" <<'SHARE_IMAGE'
from pathlib import Path
import struct, sys
image = Path(sys.argv[1]).read_bytes()
assert image.startswith(b'\x89PNG\r\n\x1a\n'), 'Social preview must be a PNG'
assert image[12:16] == b'IHDR' and struct.unpack('>II', image[16:24]) == (1254, 1254), 'Social image dimensions must match the metadata'
SHARE_IMAGE
require_snippet "$ROOT_DIR/index.html" 'site-assets/arcade/launcher/forge-banner.png'
require_snippet "$ROOT_DIR/index.html" 'class="arcade-cabinet fp-wrap"'
require_snippet "$ROOT_DIR/index.html" 'site-assets/arcade/launcher/gate-portrait.png'
require_snippet "$ROOT_DIR/index.html" 'data-compatibility-count'
require_snippet "$ROOT_DIR/index.html" 'href="compatibility.html"'
require_snippet "$ROOT_DIR/index.html" 'data-i18n="refresh.playable"'
require_snippet "$ROOT_DIR/index.html" 'data-home-search'
require_snippet "$ROOT_DIR/index.html" 'data-compatibility-platform'
require_snippet "$ROOT_DIR/index.html" 'data-home-games'
require_snippet "$ROOT_DIR/index.html" '<strong data-compatibility-count aria-live="polite">—</strong>'
require_snippet "$ROOT_DIR/index.html" 'href="https://github.com/sponsors/facta-leopard"'
require_snippet "$ROOT_DIR/index.html" 'src="compatibility.js?v=20261019-game-groups"'
require_snippet "$ROOT_DIR/index.html" 'src="announcements.js?v=20261101-release250"'
require_snippet "$ROOT_DIR/index.html" 'src="developer-apps.js?v=20261004-badges"'
require_snippet "$ROOT_DIR/index.html" 'data-latest-announcement'
require_snippet "$ROOT_DIR/index.html" 'data-announcement-summary'
require_snippet "$ROOT_DIR/index.html" 'data-announcement-date'
require_snippet "$ROOT_DIR/index.html" 'id="other-apps"'
require_snippet "$ROOT_DIR/index.html" 'data-developer-app-grid'
require_snippet "$ROOT_DIR/index.html" 'data-developer-view="development"'
require_snippet "$ROOT_DIR/index.html" 'class="release-evidence-copy"'
require_snippet "$ROOT_DIR/index.html" 'DIRECTX'
require_snippet "$ROOT_DIR/index.html" 'METAL'
require_snippet "$ROOT_DIR/index.html" 'macOS GAME MODE'
require_snippet "$ROOT_DIR/index.html" 'data-i18n="home.worldFirstRouteGameMode"'
require_snippet "$ROOT_DIR/index.html" 'data-i18n="home.sponsorMark"'
require_snippet "$ROOT_DIR/site-assets/dlss5.html" 'THE WORLD’S FIRST*'
require_snippet "$ROOT_DIR/index.html" 'data-poster-version="2.0.0"'
require_snippet "$ROOT_DIR/index.html" 'src="site-assets/version-posters/forgeplay-2.0.0.png"'
if rg -q 'data-poster-version="DLSS5"' "$ROOT_DIR/index.html"; then
  fail "versioned posters must not retain the old DLSS5 preview label"
fi
require_snippet "$ROOT_DIR/index.html" 'data-poster-version="VR" aria-label="View ForgePlay VR poster"'
require_snippet "$ROOT_DIR/index.html" 'src="site-assets/version-posters/forgeplay-vr-preview.jpg"'
require_snippet "$ROOT_DIR/index.html" 'data-poster-version="VM" data-poster-preview'
require_snippet "$ROOT_DIR/index.html" 'src="site-assets/version-posters/forgeplay-vm-preview.jpg"'
require_snippet "$ROOT_DIR/index.html" 'src="site-assets/version-posters.js?v=20260929-vr1"'
python3 - "$ROOT_DIR" <<'POSTERS'
from pathlib import Path
import re, sys
root = Path(sys.argv[1])
page = (root / 'index.html').read_text()
cards = re.findall(r'<button\b[^>]*data-poster-version="([^"]+)"[^>]*>', page)
previews = re.findall(r'<button\b[^>]*data-poster-preview[^>]*>', page)
if cards != ['1.0','1.1','1.2','1.3','2.0.0','2.1.0','2.2.0','2.3.0','2.4.0','2.5.0','VR','Next Update','VM'] or len(previews) != 2 or any(f'data-poster-version="{name}"' not in previews[i] for i, name in enumerate(['Next Update','VM'])):
    raise SystemExit('Release posters must remain versioned; the released VR poster follows 2.5.0, then next-update and VM previews')
if 'src="site-assets/version-posters/forgeplay-2.5.0.png" width="1024" height="1536"' not in page:
    raise SystemExit('2.5.0 must use the supplied Lower Ping poster')
if not (root / 'site-assets/version-posters/forgeplay-2.5.0.png').read_bytes().startswith(b'\x89PNG\r\n\x1a\n'):
    raise SystemExit('2.5.0 poster must be a valid PNG asset')
if 'src="site-assets/version-posters/forgeplay-graphics-independence-preview-20261101.png" width="1024" height="1536"' not in page:
    raise SystemExit('Next update must use the supplied Graphics Independence preview poster')
if not (root / 'site-assets/version-posters/forgeplay-graphics-independence-preview-20261101.png').read_bytes().startswith(b'\x89PNG\r\n\x1a\n'):
    raise SystemExit('Graphics Independence preview must be a valid PNG asset')
if 'src="site-assets/announcements/forgeplay-2-4-0-poster.jpg" width="853" height="1280"' not in page:
    raise SystemExit('2.4.0 must use the supplied Make It Yours release poster')
preview = (root / 'site-assets/announcements/forgeplay-2-4-0-poster.jpg').read_bytes()
if not preview.startswith(b'\xff\xd8\xff'):
    raise SystemExit('The Make It Yours preview must use the replacement JPEG')
if 'src="site-assets/announcements/forgeplay-2-1-0-poster.png"' not in page:
    raise SystemExit('2.1.0 must use the approved release poster')
if 'src="site-assets/version-posters/forgeplay-2.2.0.jpg" width="853" height="1280"' not in page:
    raise SystemExit('2.2.0 must use the user-provided versioned poster')
if not (root / 'site-assets/version-posters/forgeplay-2.2.0.jpg').read_bytes().startswith(b'\xff\xd8\xff'):
    raise SystemExit('2.2.0 poster must be a valid JPEG asset')
if 'src="site-assets/version-posters/forgeplay-2.3.0.png" width="1024" height="1536"' not in page:
    raise SystemExit('2.3.0 must retain the supplied release poster dimensions')
if not (root / 'site-assets/version-posters/forgeplay-2.3.0.png').read_bytes().startswith(b'\x89PNG\r\n\x1a\n'):
    raise SystemExit('2.3.0 must use the corrected user-provided PNG')
if 'src="site-assets/announcements/forgeplay-2-3-0-preview-poster.png"' in page:
    raise SystemExit('The old 2.3.0 preview must not remain in the poster shelf')
if 'src="site-assets/version-posters/forgeplay-memory-control-preview.jpg"' in page:
    raise SystemExit('The superseded keyboard preview must not remain in the poster shelf')
for name in ['forgeplay-memory-control-preview.jpg','forgeplay-vr-preview.jpg','forgeplay-vm-preview.jpg','forgeplay-ai-coordinator-preview.jpg']:
    if not (root / 'site-assets/version-posters' / name).read_bytes().startswith(b'\xff\xd8\xff'):
        raise SystemExit('Preview poster must be a valid JPEG asset: '+name)
POSTERS

require_snippet "$ROOT_DIR/compatibility.html" 'data-compatibility-list'
require_snippet "$ROOT_DIR/compatibility.html" 'data-compatibility-platform'
for html in index.html compatibility.html; do
  require_snippet "$ROOT_DIR/$html" 'site-assets/compatibility-platforms.css?v=20260929-1'
  for platform in steam battlenet epic stove exe vr unknown; do
    require_snippet "$ROOT_DIR/$html" "value=\"$platform\""
  done
done
require_snippet "$ROOT_DIR/compatibility.html" 'data-i18n-placeholder="compat.searchPlaceholder"'
require_snippet "$ROOT_DIR/compatibility.html" 'M4 Pro · 24GB'
require_snippet "$ROOT_DIR/compatibility.html" 'Report games that work—and games with problems.'
require_snippet "$ROOT_DIR/compatibility.html" 'Playable in Game Mode'
require_snippet "$ROOT_DIR/compatibility.html" 'Diagnostic logs help us investigate.'
require_snippet "$ROOT_DIR/compatibility.html" 'data-i18n="compat.logLabel"'
require_snippet "$ROOT_DIR/compatibility.html" 'issues/new?template=compatibility-report.yml'
require_snippet "$ROOT_DIR/compatibility.html" '<strong data-compatibility-count aria-live="polite">—</strong>'
require_snippet "$ROOT_DIR/compatibility.html" 'href="site.css?v=20260811-22"'
require_snippet "$ROOT_DIR/compatibility.html" 'src="site.js?v=20261101-release250"'
require_snippet "$ROOT_DIR/compatibility.html" 'src="site-assets/current-release.js?v=20260905-7"'
require_snippet "$ROOT_DIR/compatibility.html" 'src="site-assets/website-compatibility.js?v=20261024-note-links"'
require_snippet "$ROOT_DIR/site-assets/guide.html" 'src="site-assets/website-compatibility.js?v=20261019-game-groups"'
require_snippet "$ROOT_DIR/compatibility.html" 'src="compatibility.js?v=20261019-game-groups"'
require_snippet "$ROOT_DIR/compatibility.html" '<strong data-compatibility-device>M4 Pro · 24GB</strong>'
require_snippet "$ROOT_DIR/compatibility.html" 'data-current-release-card'
require_snippet "$ROOT_DIR/compatibility.html" 'data-current-release-tag'
require_snippet "$ROOT_DIR/compatibility.html" 'data-current-release-meta'
require_snippet "$ROOT_DIR/compatibility.html" 'data-i18n="compat.currentReleaseLabel"'
require_snippet "$ROOT_DIR/compatibility.html" 'data-i18n="compat.currentReleaseLoading"'
require_snippet "$ROOT_DIR/compatibility.html" 'data-i18n="compat.currentReleaseLink"'
require_snippet "$ROOT_DIR/compatibility.html" 'data-i18n="compat.columnTestedForgePlayVersions"'
require_snippet "$ROOT_DIR/compatibility.html" 'data-i18n="compat.columnMacOSVersion"'
require_snippet "$ROOT_DIR/compatibility.html" 'data-i18n="compat.columnRecords"'
require_snippet "$ROOT_DIR/compatibility.js" 'forgeplay:localechange'
require_snippet "$ROOT_DIR/compatibility.js" 'const catalog = () => window.ForgePlayWebCatalog'
require_snippet "$ROOT_DIR/compatibility.js" 'catalog().load()'
require_snippet "$ROOT_DIR/compatibility.js" 'catalog().gameGroups('
require_snippet "$ROOT_DIR/compatibility.js" 'catalog().sortReports('
require_snippet "$ROOT_DIR/compatibility.js" 'catalog().compareGameGroups(left, right)'
require_snippet "$ROOT_DIR/compatibility.js" 'catalog().describe('
require_snippet "$ROOT_DIR/site-assets/home-experience.js" 'window.ForgePlayWebCatalog.load()'
require_snippet "$ROOT_DIR/site-assets/home-experience.js" 'window.ForgePlayWebCatalog.gameGroups('
require_snippet "$ROOT_DIR/site-assets/home-experience.js" 'window.ForgePlayWebCatalog.sortReports('
require_snippet "$ROOT_DIR/site-assets/home-experience.js" ').sort(window.ForgePlayWebCatalog.compareGameGroups)'
require_snippet "$ROOT_DIR/site-assets/home-experience.js" 'window.ForgePlayWebCatalog.describe('
require_snippet "$ROOT_DIR/site-assets/home-experience.js" 'record.dataset.status = report.status'
for html in index.html compatibility.html; do
  require_snippet "$ROOT_DIR/$html" 'href="site-assets/compatibility-records.css?v=20261018-1"'
done
require_snippet "$ROOT_DIR/compatibility.js" 'catalog().renderNote(notesCell, reportNote(report, selectedLocale))'
require_snippet "$ROOT_DIR/compatibility.js" 'catalog().renderNote(summaryNote, reportNote(summaryRecord.report, selectedLocale))'
require_snippet "$ROOT_DIR/site-assets/home-experience.js" 'window.ForgePlayWebCatalog.renderNote(note,'
require_snippet "$ROOT_DIR/site-assets/website-compatibility.js" 'site-data/compatibility-games.json'
require_snippet "$ROOT_DIR/site-assets/website-compatibility.js" 'site-data/website-compatibility-reports.json'
if ! grep -Eq 'cache[[:space:]]*:[[:space:]]*"no-store"' "$ROOT_DIR/site-assets/website-compatibility.js"; then
  fail "website-compatibility.js must request uncached compatibility data"
fi
require_snippet "$ROOT_DIR/site-assets/website-compatibility.js" 'url.searchParams.set("refresh", Date.now().toString())'
require_snippet "$ROOT_DIR/site-assets/website-compatibility.js" 'window.ForgePlayWebCatalog'
require_snippet "$ROOT_DIR/site-assets/website-compatibility.js" 'window.ForgePlayCurrentRelease'
require_snippet "$ROOT_DIR/site-assets/current-release.js" 'window.ForgePlayCurrentRelease = '
require_snippet "$ROOT_DIR/compatibility.js" 'entry.dataset.tone = summary.tone'
require_snippet "$ROOT_DIR/site-assets/home-experience.js" 'details.dataset.tone = assessment.tone'
for script in compatibility.js site-assets/home-experience.js site-assets/website-compatibility.js; do
  if grep -Eq 'innerHTML|outerHTML|insertAdjacentHTML|document\.write' "$ROOT_DIR/$script"; then
    fail "$script must render compatibility data without unsafe HTML insertion"
  fi
done
require_snippet "$ROOT_DIR/compatibility.js" '"github-issue": "compat.verificationGitHubIssue"'
require_snippet "$ROOT_DIR/compatibility.js" '"community-report": "compat.verificationCommunityReport"'
require_snippet "$ROOT_DIR/compatibility.js" 'compat.verificationDeveloperNote'
require_snippet "$ROOT_DIR/compatibility.js" '"security-module": "compat.blockerSecurityModule"'
require_snippet "$ROOT_DIR/compatibility.js" 'Number.isInteger(profile.unifiedMemoryGB)'
require_snippet "$ROOT_DIR/compatibility.js" 'const formatMacOSVersion = (profile) => ('
require_snippet "$ROOT_DIR/compatibility.js" 'profile.macOSVersion.trim()'
require_snippet "$ROOT_DIR/compatibility.js" 'report.reporter ? "@" + report.reporter : null'
require_snippet "$ROOT_DIR/compatibility.js" 'const localizedNote = localizedText(report.notes, selectedLocale)'
require_snippet "$ROOT_DIR/compatibility.js" 'report.forgePlayVersion'
require_snippet "$ROOT_DIR/compatibility.js" 'development: "compat.versionDevelopment"'
require_snippet "$ROOT_DIR/compatibility.js" 'message(versionMessageKey, "Development build")'
require_snippet "$ROOT_DIR/compatibility.js" 'report.gameVersion'
require_snippet "$ROOT_DIR/compatibility.js" 'const appendVersionBadges = (cell, records, resolveVersion) => {'
require_snippet "$ROOT_DIR/compatibility.js" '({ profile }) => formatMacOSVersion(profile)'
require_snippet "$ROOT_DIR/compatibility.js" 'compatibility-blocked-button'
require_snippet "$ROOT_DIR/compatibility.js" 'updatePanelState("blocked")'
require_snippet "$ROOT_DIR/site-assets/current-release.js" 'site-data/current-release.json'
require_snippet "$ROOT_DIR/site-assets/current-release.js" 'const cacheBustedDataURL = (path) =>'
require_snippet "$ROOT_DIR/site-assets/current-release.js" 'url.searchParams.set("refresh", Date.now().toString())'
require_snippet "$ROOT_DIR/site-assets/current-release.js" 'cache: "no-store"'
require_snippet "$ROOT_DIR/site-assets/current-release.js" 'const validateManifest = (candidate) =>'
require_snippet "$ROOT_DIR/site-assets/current-release.js" 'candidate.buildNumber'
require_snippet "$ROOT_DIR/site-assets/current-release.js" 'const trustedHost = "github.com"'
require_snippet "$ROOT_DIR/site-assets/current-release.js" 'data-current-release-status-summary'
require_snippet "$ROOT_DIR/site-assets/current-release.js" 'data-current-release-download'
require_snippet "$ROOT_DIR/site-assets/current-release.js" 'forgeplay:localechange'
require_snippet "$ROOT_DIR/site-assets/current-release.js" 'element.textContent = value'
if grep -Eq 'innerHTML|outerHTML|insertAdjacentHTML|document\.write' \
  "$ROOT_DIR/site-assets/current-release.js"; then
  fail "current-release.js must render release data without unsafe HTML insertion"
fi
require_snippet "$ROOT_DIR/site.js" '"compat.statusPlayable": "게임 모드로 플레이 가능"'
require_snippet "$ROOT_DIR/site.js" '"compat.columnTestedForgePlayVersions": "확인한 ForgePlay 버전"'
require_snippet "$ROOT_DIR/site.js" '"compat.columnMacOSVersion": "macOS 버전"'
require_snippet "$ROOT_DIR/site.js" '"compat.columnForgePlayVersion": "ForgePlay 버전"'
require_snippet "$ROOT_DIR/site.js" '"compat.columnGameVersion": "게임 버전"'
require_snippet "$ROOT_DIR/site.js" '"compat.versionNotReported": "버전 미기재"'
require_snippet "$ROOT_DIR/site.js" '"compat.versionDevelopment": "개발 빌드"'
require_snippet "$ROOT_DIR/site.js" '"compat.blockedRecords": "플레이 불가 기록 {count}건"'
require_snippet "$ROOT_DIR/site.js" '"compat.verificationGitHubIssue": "GitHub 이슈 제보"'
require_snippet "$ROOT_DIR/site.js" '"compat.verificationCommunityReport": "커뮤니티 제보"'
require_snippet "$ROOT_DIR/site.js" '"compat.deviceNotReported": "기기 정보 없음"'
require_snippet "$ROOT_DIR/site.js" '"compat.blockerSecurityModule": "보안 모듈로 인해 실행이 제한됩니다."'
require_snippet "$ROOT_DIR/site.css" '.compatibility-macos-version-cell {'
require_snippet "$ROOT_DIR/site.css" 'grid-row: 1 / 7;'
require_snippet "$ROOT_DIR/site.css" '.compatibility-release-summary strong {'
require_snippet "$ROOT_DIR/site.css" '.compatibility-release-summary[data-release-state="error"] strong {'
require_snippet "$ROOT_DIR/site-data/README.md" 'Current stable release manifest'
require_snippet "$ROOT_DIR/site-data/README.md" '`current-release.json`'
require_snippet "$ROOT_DIR/site-data/README.md" 'monotonically increasing integer `buildNumber`'
require_snippet "$ROOT_DIR/site-data/README.md" '`docs/update-check-contract.md`'
require_snippet "$ROOT_DIR/site-data/README.md" 'Excel / spreadsheet import contract'
require_snippet "$ROOT_DIR/site-data/README.md" 'Compatibility-only update workflow'
require_snippet "$ROOT_DIR/site-data/README.md" 'Edit `compatibility-games.json`'
require_snippet "$ROOT_DIR/site-data/README.md" 'Website-only community reports'
require_snippet "$ROOT_DIR/site-data/README.md" '`website-compatibility-reports.json`, not `compatibility-games.json`'
require_snippet "$ROOT_DIR/site-data/README.md" 'Same-day website-only updates are allowed.'
require_snippet "$ROOT_DIR/site-data/README.md" 'Promoting website-first reports to the app catalog'
require_snippet "$ROOT_DIR/site-data/README.md" 'remove those same IDs from the website supplement'
require_snippet "$ROOT_DIR/site-data/README.md" '`testProfiles` and `reports` arrays are allowed'
require_snippet "$ROOT_DIR/site-data/README.md" '`reporter`'
require_snippet "$ROOT_DIR/site-data/README.md" '`forgeplay_version`'
require_snippet "$ROOT_DIR/site-data/README.md" 'use `development` for an unreleased development build'
require_snippet "$ROOT_DIR/site-data/README.md" '`game_version`'
require_snippet "$ROOT_DIR/site-data/README.md" 'Developer app catalog'
require_snippet "$ROOT_DIR/site-data/README.md" 'Packages/CreatorApps'
require_snippet "$ROOT_DIR/site-data/README.md" 'Why ForgePlay exists — full text'
require_snippet "$ROOT_DIR/site-data/README.md" 'raw Markdown is never inserted into the page'
require_snippet "$ROOT_DIR/site-data/README.md" 'Routine compatibility database additions and result changes must not create'
require_snippet "$ROOT_DIR/site-data/README.md" 'No raw HTML or Markdown is rendered.'
require_snippet "$ROOT_DIR/updates.html" 'data-announcement-list'
require_snippet "$ROOT_DIR/updates.html" 'data-nav-page="updates"'
require_snippet "$ROOT_DIR/updates.html" 'src="announcements.js?v=20261101-release250"'
for page in updates.html site-assets/guide.html; do
  require_snippet "$ROOT_DIR/$page" 'src="site-assets/video-card.js?v=20261013-1"'
  require_snippet "$ROOT_DIR/$page" 'href="site-assets/video-card.css?v=20261013-1"'
done
node --check "$ROOT_DIR/site-assets/video-card.js"
require_snippet "$ROOT_DIR/updates.html" 'Release notes, important notices, and development news.'
require_snippet "$ROOT_DIR/announcements.js" 'site-data/announcements.json'
require_snippet "$ROOT_DIR/announcements.js" 'forgeplay:localechange'
require_snippet "$ROOT_DIR/announcements.js" 'applyLinkDestination'
require_snippet "$ROOT_DIR/announcements.js" 'const cacheBustedDataURL = (path) =>'
require_snippet "$ROOT_DIR/announcements.js" 'url.searchParams.set("refresh", Date.now().toString())'
require_snippet "$ROOT_DIR/announcements.js" 'const localizedParagraphs = (value, selectedLocale) =>'
require_snippet "$ROOT_DIR/announcements.js" 'const announcementAnchorId = (identifier) => `update-${identifier}`'
require_snippet "$ROOT_DIR/announcements.js" 'article.id = announcementAnchorId(announcement.id)'
require_snippet "$ROOT_DIR/announcements.js" 'announcement.href !== announcementDetailHref(announcement.id)'
require_snippet "$ROOT_DIR/announcements.js" 'requestedCard.scrollIntoView({ block: "start" })'
require_snippet "$ROOT_DIR/announcements.js" 'disclosure.open = true'
require_snippet "$ROOT_DIR/announcements.js" 'body.className = "update-card-body"'
require_snippet "$ROOT_DIR/announcements.js" 'const bulletLinePattern = /^(\s*)-\s+(.+)$/'
require_snippet "$ROOT_DIR/announcements.js" 'const appendStructuredParagraph = (parent, paragraph) =>'
require_snippet "$ROOT_DIR/announcements.js" 'cache: "no-store"'
require_snippet "$ROOT_DIR/site.css" '.update-card-body {'
require_snippet "$ROOT_DIR/site.css" 'gap: 20px;'
require_snippet "$ROOT_DIR/site.css" '.update-card-section-title {'
require_snippet "$ROOT_DIR/site.css" '.update-card-list {'
if grep -Eq 'innerHTML|outerHTML|insertAdjacentHTML|document\.write' \
  "$ROOT_DIR/announcements.js"; then
  fail "announcements.js must render notices without unsafe HTML insertion"
fi
require_snippet "$ROOT_DIR/developer-apps.js" 'site-data/developer-apps.json'
require_snippet "$ROOT_DIR/developer-apps.js" 'data-developer-platform'
require_snippet "$ROOT_DIR/developer-apps.js" 'data-developer-view'
require_snippet "$ROOT_DIR/developer-apps.js" 'database.inDevelopment'
require_snippet "$ROOT_DIR/developer-apps.js" 'cache: "no-store"'
require_snippet "$ROOT_DIR/developer-apps.js" 'forgeplay:localechange'
if grep -Eq 'innerHTML|outerHTML|insertAdjacentHTML|document\.write' \
  "$ROOT_DIR/developer-apps.js"; then
  fail "developer-apps.js must render the catalog without unsafe HTML insertion"
fi

require_snippet "$ROOT_DIR/why.html" 'Why I Built ForgePlay'
require_snippet "$ROOT_DIR/why.html" 'site-assets/arcade/launcher/gate-portrait.png'
require_snippet "$ROOT_DIR/why.html" 'iron rice bowl'
require_snippet "$ROOT_DIR/why.html" 'CodeWeavers’ long contribution to Wine deserves recognition'
require_snippet "$ROOT_DIR/why.html" 'If progress stalled because no one could challenge it'
require_snippet "$ROOT_DIR/why.html" '경쟁이 없어서 멈췄다면, 경쟁자를 만들어 주겠다!'
require_snippet "$ROOT_DIR/why.html" 'game engines and graphics—including the DirectX and Metal stacks'
require_snippet "$ROOT_DIR/why.html" '게임 엔진과 그래픽스, DirectX와 Metal 기술 스택'
require_snippet "$ROOT_DIR/why.html" 'href="https://github.com/Facta-Leopard/ForgePlay/tree/main"'
require_snippet "$ROOT_DIR/why.html" '공개 소스 보기 ↗'
require_snippet "$ROOT_DIR/why.html" 'href="site-assets/why-story.css?v=20260730-2"'
require_snippet "$ROOT_DIR/why.html" 'src="site-assets/why-story.js?v=20260730-1"'
require_snippet "$ROOT_DIR/why.html" 'id="full-story"'
require_snippet "$ROOT_DIR/why.html" 'data-why-story'
require_snippet "$ROOT_DIR/why.html" 'data-why-story-toc'
require_snippet "$ROOT_DIR/why.html" 'data-why-story-content'
require_snippet "$ROOT_DIR/why.html" 'Why ForgePlay Exists — Full Text'
require_snippet "$ROOT_DIR/site-assets/why-story.js" 'const storyDataRoot = "site-data/why-story"'
require_snippet "$ROOT_DIR/site-assets/why-story.js" 'document.createTextNode'
require_snippet "$ROOT_DIR/site-assets/why-story.js" 'content.replaceChildren'
require_snippet "$ROOT_DIR/site-assets/why-story.js" 'cache: "no-store"'
require_snippet "$ROOT_DIR/site-assets/why-story.js" 'forgeplay:localechange'
require_snippet "$ROOT_DIR/site-assets/why-story.js" '"zh-Hans"'
require_snippet "$ROOT_DIR/site-assets/why-story.js" '"zh-Hant"'
if grep -Eq 'innerHTML|outerHTML|insertAdjacentHTML|document\\.write' "$ROOT_DIR/site-assets/why-story.js"; then
  fail "why-story.js must render the statement without unsafe HTML insertion"
fi

require_snippet "$ROOT_DIR/license.html" 'ForgePlay 2.5.0 (Build 13) is a multi-license distribution.'
require_snippet "$ROOT_DIR/license.html" 'GPL-3.0-only'
require_snippet "$ROOT_DIR/license.html" 'Corresponding Source'
require_snippet "$ROOT_DIR/license.html" 'Native/NeuralRendering/'
require_snippet "$ROOT_DIR/license.html" 'NeuralWorker.swift'
require_snippet "$ROOT_DIR/license.html" 'Copyright © 2026 Facta-Leopard'
require_snippet "$ROOT_DIR/license.html" 'Copyright (c) 2026 Stefanos Pasios'
require_snippet "$ROOT_DIR/license.html" 'site-data/licenses/2.0.0/LICENSE.txt'
require_snippet "$ROOT_DIR/license.html" 'site-data/licenses/2.0.0/HyPER-GAN-LICENSE.txt'
require_snippet "$ROOT_DIR/license.html" 'not accept external code contributions'
require_snippet "$ROOT_DIR/license.html" 'data-i18n="license.mastheadLabel"'
require_snippet "$ROOT_DIR/license.html" 'data-i18n-aria-label="license.mastheadAria"'
require_snippet "$ROOT_DIR/license.html" 'data-i18n="license.mastheadScope"'
require_snippet "$ROOT_DIR/license.html" 'data-i18n="license.filesLabel"'
require_snippet "$ROOT_DIR/license.html" 'ForgePlay 2.5.0의 라이선스와 공개 소스'
require_snippet "$ROOT_DIR/license.html" 'Licenses and public source for ForgePlay 2.5.0'
require_snippet "$ROOT_DIR/license.html" 'Lizenzen und öffentliche Quellen für ForgePlay 2.5.0'
require_snippet "$ROOT_DIR/license.html" 'Licencias y código público de ForgePlay 2.5.0'
require_snippet "$ROOT_DIR/license.html" 'Licences et sources publiques de ForgePlay 2.5.0'
require_snippet "$ROOT_DIR/license.html" 'ForgePlay 2.5.0のライセンスと公開ソース'
require_snippet "$ROOT_DIR/license.html" 'ForgePlay 2.5.0 的许可证与公开源码'
require_snippet "$ROOT_DIR/license.html" 'ForgePlay 2.5.0 的授權與公開原始碼'
require_snippet "$ROOT_DIR/license.html" 'href="LICENSE.md" download'
require_snippet "$ROOT_DIR/license.html" 'href="LICENSES/GPL-3.0-only.txt" download'
python3 - "$ROOT_DIR" <<'LICENSE220'
from pathlib import Path
import hashlib, json, re, sys
root = Path(sys.argv[1])
notices = root / 'site-data/licenses/2.2.0'
snapshot = json.loads((notices / 'NOTICE-SNAPSHOT.json').read_text())
assert (snapshot['version'], snapshot['build']) == ('2.2.0', 8)
assert snapshot['archiveSHA256'] == '45a004f09e7de2c97dcdf620a1778b8b3f155fa3909c193fa6eaa52cabba2019'
assert snapshot['sourceURL'].endswith('/v2.2.0/ForgePlay-2.2.0-8-OpenSource.tar.gz')
assert len(snapshot['files']) == 18
for item in snapshot['files']:
    assert Path(item['path']).name == item['path']
    path = notices / item['path']
    assert path.is_file() and not path.is_symlink()
    assert path.stat().st_size == item['byteSize']
    assert hashlib.sha256(path.read_bytes()).hexdigest() == item['sha256']
scope = json.loads((notices / 'SOURCE-BOUNDARIES.json').read_text())
assert (scope['version'], str(scope['build'])) == ('2.2.0', '8')
assert scope['completeMacApplicationSource'] is False
current = root / 'site-data/licenses/2.4.0'
current_snapshot = json.loads((current / 'NOTICE-SNAPSHOT.json').read_text())
assert (current_snapshot['version'], current_snapshot['build']) == ('2.4.0', 11)
assert current_snapshot['archiveSHA256'] == 'a7eeeaebad5eb626e271d0f59b61eaf58e4d0cfb21ccde277fd156aed73cab52'
assert current_snapshot['sourceURL'].endswith('/v2.4.0/ForgePlay-2.4.0-11-OpenSource.tar.gz')
assert len(current_snapshot['files']) == 26
for item in current_snapshot['files']:
    assert Path(item['path']).name == item['path']
    data = (current / item['path']).read_bytes()
    assert len(data) == item['byteSize'] and hashlib.sha256(data).hexdigest() == item['sha256']
page = (root / 'license.html').read_text()
current241 = root / 'site-data/licenses/2.4.1'
snapshot241 = json.loads((current241 / 'NOTICE-SNAPSHOT.json').read_text())
assert (snapshot241['version'], snapshot241['build']) == ('2.4.1', 12)
assert snapshot241['archiveSHA256'] == 'fdda327e07852186f96d88de8f60ae90ba3b6f2625f8c255aca2eeb558161394'
assert snapshot241['sourceURL'].endswith('/v2.4.1/ForgePlay-2.4.1-12-OpenSource.tar.gz')
assert len(snapshot241['files']) == 26
for item in snapshot241['files']:
    assert Path(item['path']).name == item['path']
    data = (current241 / item['path']).read_bytes()
    assert len(data) == item['byteSize'] and hashlib.sha256(data).hexdigest() == item['sha256']
current250 = root / 'site-data/licenses/2.5.0'
snapshot250 = json.loads((current250 / 'NOTICE-SNAPSHOT.json').read_text())
assert (snapshot250['version'], snapshot250['build']) == ('2.5.0', 13)
assert snapshot250['archiveSHA256'] == '0bb7b9ccab9b3369276cdb96d409866a55ab4765c01b4a3b371b3ee6a0b3a3b4'
assert snapshot250['sourceURL'].endswith('/v2.5.0/ForgePlay-2.5.0-13-OpenSource.tar.gz')
assert len(snapshot250['files']) == 26
for item in snapshot250['files']:
    assert Path(item['path']).name == item['path']
    target = current250 / item['path']
    assert target.is_file() and not target.is_symlink()
    data = target.read_bytes()
    assert len(data) == item['byteSize'] and hashlib.sha256(data).hexdigest() == item['sha256']
for lang in ('ko','en','de','es','fr','ja','zh-Hans','zh-Hant'):
    article = re.search(r'<article id="license-' + lang + r'".*?</article>', page, re.S).group()
    assert len(re.findall('class="license-scope-number"', article)) == 6
    for term in ('2.5.0', 'BUILD 13', 'ForgePlay AI Coordinator', 'ForgePlayVP', 'Open RAIL-M', 'Apache-2.0', 'BSD-3-Clause', 'WRAPPER-PERMISSION.txt', 'SOURCE-BOUNDARIES.json', 'LUPAIN-SCOPE.json', 'SpoofDPI 1.5.5', 'license-optional-fonts'):
        assert term in article, (lang, term)
    assert '/v2.0.0/' not in article
assert 'THREE NATIVE IMPLEMENTATIONS' not in page
print('Release 2.5.0 licensing scope and immutable 2.5.0/2.4.1/2.4.0/2.2.0 notice hashes passed.')
LICENSE220

require_snippet "$ROOT_DIR/site-data/announcements-full.json" '"de": "ForgePlay stellt den macOS-Spielmodus in den Mittelpunkt."'
require_snippet "$ROOT_DIR/site-data/announcements-full.json" '"es": "ForgePlay sitúa el modo Juego de macOS en el centro."'
require_snippet "$ROOT_DIR/site-data/announcements-full.json" '"fr": "ForgePlay place le mode Jeu de macOS au centre."'
require_snippet "$ROOT_DIR/site-data/announcements-full.json" '"ja": "ForgePlayはmacOSのゲームモードを中核に据えました。"'
require_snippet "$ROOT_DIR/site-data/announcements-full.json" '"id": "next-forgeplay-update-underway"'
require_snippet "$ROOT_DIR/site-data/announcements-full.json" '"id": "macos-27-rosetta-reinstall"'
require_snippet "$ROOT_DIR/site-data/announcements-full.json" '"ko": "[공지] macOS 27 Golden Gate 업데이트 후 Rosetta 재설치 안내"'
require_snippet "$ROOT_DIR/site-data/announcements-full.json" 'softwareupdate --install-rosetta'
require_snippet "$ROOT_DIR/site-data/announcements-full.json" 'https://developer.apple.com/tutorials/data/documentation/macos-release-notes/macos-27-release-notes.json'
require_snippet "$ROOT_DIR/site-data/announcements-full.json" '"ko": "다음 ForgePlay 업데이트를 준비하고 있습니다."'
require_snippet "$ROOT_DIR/site-data/announcements-full.json" '"id": "forgeplay-1-1-released"'
require_snippet "$ROOT_DIR/site-data/announcements-full.json" '"ko": "ForgePlay 1.1 업데이트 출시!"'
require_snippet "$ROOT_DIR/site-data/announcements-full.json" 'DirectX 12가 적용되지 않던 문제 수정'
require_snippet "$ROOT_DIR/site-data/announcements-full.json" 'Wine 11.12'
require_snippet "$ROOT_DIR/site-data/announcements-full.json" 'Game Porting Toolkit(GPTK) 4.0 beta'
require_snippet "$ROOT_DIR/site-data/announcements-full.json" 'GitHub Sponsors'
require_snippet "$ROOT_DIR/site-data/announcements-full.json" '"id": "forgeplay-1-0-released"'
require_snippet "$ROOT_DIR/site-data/announcements-full.json" '"ko": "ForgePlay 1.0을 공개했습니다."'
require_snippet "$ROOT_DIR/site-data/announcements-full.json" '"href": "https://github.com/Facta-Leopard/ForgePlay/releases/tag/v1.0.0"'

if grep -Fq 'home.releaseTitle' "$ROOT_DIR/index.html" "$ROOT_DIR/site.js"; then
  fail "the removed homepage release title must not remain"
fi

if grep -Fq '"id": "compatibility-database-opens"' \
  "$ROOT_DIR/site-data/announcements-full.json"; then
  fail "routine compatibility database updates must not appear in project notices"
fi

if grep -Fq 'updates.typeCompatibility' \
  "$ROOT_DIR/site.js" "$ROOT_DIR/announcements.js"; then
  fail "the retired compatibility notice category must not remain in the site"
fi

require_snippet "$ROOT_DIR/privacy.html" "does not include advertising tracking"
require_snippet "$ROOT_DIR/privacy.html" "Apple Foundation Models"
require_snippet "$ROOT_DIR/privacy.html" "without an external AI server or API key"
require_snippet "$ROOT_DIR/privacy.html" "does not ask for, store, or transmit Steam passwords"
require_snippet "$ROOT_DIR/support.html" "support bundle"
require_snippet "$ROOT_DIR/support.html" "Do not send Steam passwords"
require_snippet "$ROOT_DIR/support.html" "D3DMetal in the direct-distribution DMG"
require_snippet "$ROOT_DIR/support.html" "Steam, Microsoft Runtime, DirectX"

for lang in "${LANGS[@]}"; do
  require_snippet "$ROOT_DIR/privacy.html" "id=\"privacy-$lang\" class=\"language-section\" lang=\"$lang\""
  require_snippet "$ROOT_DIR/support.html" "id=\"support-$lang\" class=\"language-section\" lang=\"$lang\""
  require_snippet "$ROOT_DIR/why.html" "id=\"why-$lang\" class=\"language-section story-language\" lang=\"$lang\""
  require_snippet "$ROOT_DIR/license.html" "id=\"license-$lang\" class=\"language-section license-language\" lang=\"$lang\""
done

for localized_page in privacy.html support.html why.html license.html; do
  if grep -Fq 'data-set-locale=' "$ROOT_DIR/$localized_page"; then
    fail "$localized_page must use only the global language selector"
  fi
  if [[ "$(grep -c 'data-language-select' "$ROOT_DIR/$localized_page")" -ne 1 ]]; then
    fail "$localized_page must contain exactly one global language selector"
  fi
done

require_snippet "$ROOT_DIR/site.css" ":focus-visible"
require_snippet "$ROOT_DIR/site.css" "@media (max-width: 760px)"
require_snippet "$ROOT_DIR/site.css" "@media (prefers-reduced-motion: reduce)"
require_snippet "$ROOT_DIR/site.css" "grid-template-columns: 1fr;"
require_snippet "$ROOT_DIR/site.css" "word-break: keep-all"
require_snippet "$ROOT_DIR/site.css" ".world-first-route"
require_snippet "$ROOT_DIR/site.css" ".updates-list"
require_snippet "$ROOT_DIR/site.css" '.nav-links a[aria-current="page"]'
require_snippet "$ROOT_DIR/site.css" ".developer-app-grid"
require_snippet "$ROOT_DIR/site.css" ".developer-view-tabs"
require_snippet "$ROOT_DIR/site.css" ".developer-project-card"
require_snippet "$ROOT_DIR/site.css" ".release-evidence-copy"
require_snippet "$ROOT_DIR/site.css" ".release-actions"
require_snippet "$ROOT_DIR/site.css" ".release-status.live"
require_snippet "$ROOT_DIR/site-assets/why-story.css" ".founder-note-cover"
require_snippet "$ROOT_DIR/site-assets/why-story.css" ".founder-note-paper"
require_snippet "$ROOT_DIR/site-assets/why-story.css" ".founder-note-toc"
require_snippet "$ROOT_DIR/site-assets/why-story.css" "@media (max-width: 760px)"
require_snippet "$ROOT_DIR/site-assets/why-story.css" "@media (prefers-reduced-motion: reduce)"
require_snippet "$ROOT_DIR/locale-bootstrap.js" "const supportedLocales = Object.freeze(["
require_snippet "$ROOT_DIR/locale-bootstrap.js" "navigator.languages"
require_snippet "$ROOT_DIR/locale-bootstrap.js" "document.documentElement.lang = resolvedLocale"
require_snippet "$ROOT_DIR/locale-bootstrap.js" 'classList.add("locale-pending")'
require_snippet "$ROOT_DIR/site.js" "window.ForgePlayLocaleBootstrap"
require_snippet "$ROOT_DIR/site.js" "window.localStorage.setItem"
require_snippet "$ROOT_DIR/site.js" 'classList.remove("locale-pending")'
require_snippet "$ROOT_DIR/site.js" "initializeSectionNavigation"
require_snippet "$ROOT_DIR/site.js" 'section.hidden = section.getAttribute("lang") !== locale'
require_snippet "$ROOT_DIR/site.js" 'new Set(["privacy", "support", "why", "license"])'
require_snippet "$ROOT_DIR/site.js" 'window.ForgePlaySite = Object.freeze'
require_snippet "$ROOT_DIR/site.js" 'document.dispatchEvent(new CustomEvent("forgeplay:localechange"'
require_snippet "$ROOT_DIR/site.js" '"shared.navSource": "소스 코드"'
require_snippet "$ROOT_DIR/site.js" '"home.releaseStatus": "지금 다운로드 가능"'
require_snippet "$ROOT_DIR/site.js" '"home.releaseStatusVersioned": "지금 다운로드 가능 · {tag}"'
require_snippet "$ROOT_DIR/site.js" '"home.releaseStatus": "AVAILABLE NOW"'
require_snippet "$ROOT_DIR/site.js" '"home.releaseStatusVersioned": "AVAILABLE NOW · {tag}"'
require_snippet "$ROOT_DIR/site.js" '"home.releaseButtonVersioned": "Download {product} {version} · Apple-notarized DMG"'
require_snippet "$ROOT_DIR/site.js" '"home.releaseButtonVersioned": "{product} {version} · Apple 공증 DMG 다운로드"'
require_snippet "$ROOT_DIR/site.js" '"compat.currentReleaseLabel": "현재 릴리스"'
require_snippet "$ROOT_DIR/site.js" '"compat.currentReleaseUnavailable": "릴리스 정보를 일시적으로 불러올 수 없습니다."'

if grep -Fq 'shared.navCommunity' "$ROOT_DIR/site.js"; then
  fail "site.js must not contain the retired DCInside navigation localization"
fi

if grep -Fq 'community-link' "$ROOT_DIR/site.css"; then
  fail "site.css must not contain retired DCInside navigation styles"
fi

if grep -Fq '"compat.verificationCommunity":' "$ROOT_DIR/site.js"; then
  fail "site.js must not use the retired ambiguous community verification key"
fi

if grep -Fq 'releases/download/v1.0.0' \
  "$ROOT_DIR/index.html" "$ROOT_DIR/compatibility.html" "$ROOT_DIR/site.js"; then
  fail "active release UI must obtain the versioned download from current-release.json"
fi

for script in \
  locale-bootstrap.js \
  site.js \
  site-assets/current-release.js \
  site-assets/guide.js \
  site-assets/guide-app.js \
  site-assets/guide-v2.js \
  site-assets/guide-v2-icons.js \
  site-assets/guide-vr.js \
  site-assets/forge-motion.js \
  site-assets/website-compatibility.js \
  compatibility.js \
  announcements.js \
  developer-apps.js \
  site-assets/home-experience.js \
  site-assets/site-shell.js \
  site-assets/why-story.js; do
  node --check "$ROOT_DIR/$script" >/dev/null || fail "$script has invalid JavaScript syntax"
done

node - "$ROOT_DIR" <<'JS'
const assert = require("node:assert/strict");
const fs = require("node:fs");
const path = require("node:path");
const vm = require("node:vm");
const root = process.argv[2];
const readJSON = (name) => JSON.parse(fs.readFileSync(path.join(root, "site-data", name), "utf8"));
const base = readJSON("compatibility-games.json");
const additions = readJSON("website-compatibility-reports.json");
const beforeBase = JSON.stringify(base);
const beforeAdditions = JSON.stringify(additions);
const context = {window: {}};
vm.runInNewContext(
  fs.readFileSync(path.join(root, "site-assets/website-compatibility.js"), "utf8"),
  context,
  {filename: "website-compatibility.js", timeout: 1000}
);
const model = context.window.ForgePlayWebCatalog;
for (const name of ["load", "merge", "summarize", "sortReports", "describe", "compareVersions", "compareGameGroups", "platformGroups", "gameGroups", "platformLabel", "platformOf", "renderNote"]) {
  assert.equal(typeof model?.[name], "function", `website catalog must expose ${name}`);
}
context.document = {
  createTextNode: text => ({textContent:text}),
  createElement: tag => {
    assert.equal(tag, "a", "notes must never create HTML supplied in text");
    return {tagName:tag};
  }
};
const noteHost = {
  children:[],
  replaceChildren() { this.children = []; },
  append(...nodes) { this.children.push(...nodes); }
};
const officialPatchURL = "https://arrowhead.zendesk.com/hc/en-us/articles/31176395885596-Devoid-of-Liberty-7-2-0";
const existingIssueURL = "https://github.com/Facta-Leopard/ForgePlay/issues/46#issuecomment-6214346559";
model.renderNote(noteHost, `<img src=x onerror=alert(1)> ${officialPatchURL}\n${existingIssueURL} 이후`);
const noteLinks = noteHost.children.filter(node => node.tagName === "a");
assert.equal(noteLinks.length, 2);
assert.deepEqual(noteLinks.map(link => link.href), [officialPatchURL, existingIssueURL]);
assert.deepEqual(noteLinks.map(link => link.textContent), ["Arrowhead · Devoid of Liberty 7.2.0", "GitHub #46"]);
for (const link of noteLinks) {
  assert.equal(link.target, "_blank");
  assert.equal(link.rel, "noopener noreferrer");
}
assert.equal(noteHost.children[0].textContent, "<img src=x onerror=alert(1)> ");
assert.equal(noteHost.children.at(-1).textContent, " 이후");
const rejectedNoteURLs = [
  "javascript:alert(1)",
  officialPatchURL.replace("https:", "http:"),
  officialPatchURL.replace("arrowhead.zendesk.com", "arrowhead.zendesk.com.evil.test"),
  officialPatchURL.replace("arrowhead.zendesk.com", "evil.test@arrowhead.zendesk.com"),
  officialPatchURL.replace("/hc/en-us/", "/hc/ko/"),
  officialPatchURL.replace("/articles/", "/articles/%2e%2e/articles/"),
  officialPatchURL + "/", officialPatchURL + "/extra", officialPatchURL + "?redirect=evil",
  officialPatchURL + "#extra", officialPatchURL + "-extra", officialPatchURL + "%3Fquery",
  "https://evil.test/?url=" + officialPatchURL,
  existingIssueURL + "?extra=1", existingIssueURL + "/extra",
  existingIssueURL.replace("github.com", "github.com.evil.test")
];
for (const input of rejectedNoteURLs) {
  model.renderNote(noteHost, input);
  assert.equal(noteHost.children.length, 1, input);
  assert.equal(noteHost.children[0].textContent, input, "unapproved URLs must remain plain text");
}
model.renderNote(noteHost, "");
assert.equal(noteHost.children.length, 1);
assert.equal(noteHost.children[0].textContent, "");
console.log("Compatibility note links: exact official URL, GitHub #46, unsafe suffix/host rejection and text-node safety passed.");
const merged = model.merge(base, additions);
assert.equal(merged.games.length, base.games.length, "website reports must not replace games");
assert.equal(merged.reports.length, base.reports.length + additions.reports.length);
assert.equal(merged.testProfiles.length, base.testProfiles.length + additions.testProfiles.length);
assert.equal(JSON.stringify(base), beforeBase, "website merge must preserve the app catalog");
assert.equal(JSON.stringify(additions), beforeAdditions, "website merge must preserve source reports");
// Public notes describe gameplay, not how an editor copied details or assigned
// a category. These regressions supplement (not replace) reader-facing review.
const editorialNotePatterns = [
  /(?:환경|기기|사양).{0,80}(?:이전|다른) 제보.{0,30}(?:참고|참조|복사)/u,
  /개발자가 (?:전달|제공)한 (?:기기|사양|환경)/u,
  /(?:environment details.{0,100}earlier report|test environment supplied by the developer|classified as blocked based on|reporter selected Playable with issues)/i,
  /(?:Vom Entwickler übermittelte Testumgebung|Angaben zur Testumgebung.{0,80}früheren Meldung|beschriebenen Symptome.{0,80}eingestuft|Meldung war als Playable with issues)/i,
  /(?:Entorno comunicado por el desarrollador|datos del entorno.{0,80}reporte anterior|Se clasifica como no jugable por los síntomas|informante eligió Playable with issues)/i,
  /(?:Environnement transmis par le développeur|informations sur l'environnement.{0,80}précédent signalement|Classé comme non jouable d’après les symptômes|signalement était classé Playable with issues)/i,
  /(?:環境情報.{0,80}以前の報告.{0,30}参考|開発者から伝えられた環境|本文の症状に基づき.{0,30}分類|元の報告分類はPlayable with issues)/u,
  /(?:环境信息参考|开发者提供的测试环境|根据正文描述的症状归为|原反馈分类为 Playable with issues)/u,
  /(?:環境資訊參考|開發者提供的測試環境|依正文描述的症狀歸為|原回報分類為 Playable with issues)/u
];
const isEditorialNote = note => editorialNotePatterns.some(pattern => pattern.test(note));
assert.ok(isEditorialNote("환경 정보는 같은 제보자의 이전 제보를 참고했습니다."));
assert.ok(isEditorialNote("Test environment supplied by the developer: example."));
assert.equal(isEditorialNote("The same reporter tested again and confirmed smooth gameplay."),false);
assert.equal(isEditorialNote("개발자 안내: 해당 입력 문제를 확인했으며, 다음 버전에서 수정할 예정입니다."),false);
for (const entry of [...merged.reports, ...(additions.notePatches || [])]) {
  for (const [language, note] of Object.entries(entry.notes || {})) {
    assert.equal(isEditorialNote(note),false,`internal editing commentary in ${entry.id || entry.reportId}/${language}`);
  }
}
const empty = {...additions, testProfiles: [], reports: []};
assert.equal(model.merge(base, empty).reports.length, base.reports.length);

const report = (version, status) => ({forgePlayVersion: version, status, testedAt: "2099-01-01"});
const check = (reports, currentVersion, expected) => {
  const actual = model.summarize(reports, currentVersion);
  for (const [field, value] of Object.entries(expected)) {
    assert.equal(actual[field], value, `incorrect release-aware compatibility ${field}`);
  }
};
check([report("1.0", "blocked")], "1.2", {status: "blocked", tone: "yellow", warningKey: "compat.retestNeeded"});
check([report("1.2", "blocked")], "1.2", {status: "blocked", tone: "red", warningKey: null});
check([report("1.0", "playable"), report("1.2", "blocked")], "1.2", {status: "blocked", tone: "red"});
check([report("1.0", "blocked"), report("1.2", "playable")], "1.2", {status: "playable", tone: "green", warningKey: null});
check([report("1.2.0", "blocked")], "1.2", {status: "blocked", tone: "red"});
check([report(null, "blocked")], "1.2", {status: "blocked", tone: "yellow", warningKey: "compat.unversionedBlocked"});
check([report("1.0", "blocked")], null, {status: "blocked", tone: "yellow", warningKey: "compat.currentVersionUnknown"});
check([report("1.0", "playable"), report("1.2", "blocked")], "1.3", {status: "blocked", tone: "yellow", warningKey: "compat.retestNeeded"});
assert.equal(model.compareVersions("1.2.0", "1.2"), 0);
const initialReport = {...report("1.2", "playable"), id: "initial", testedAt: null};
const followupReport = {...report("1.2", "playable"), id: "followup", testedAt: null};
const publicationOrder = [initialReport, followupReport];
assert.equal(model.sortReports(publicationOrder)[0], followupReport);
assert.equal(model.summarize(publicationOrder, "1.2").headlineReports[0], followupReport);
assert.equal(publicationOrder[0], initialReport, "sorting must not reorder the source catalog");

// Groups without ordering metadata retain the assessed-status fallback.
const gameGroups = [
  {id:"legacy-blocked",status:"blocked"},
  ...Array.from({length:7},(_,i)=>({id:`playable-${i}`,status:"playable"})),
  {id:"current-blocked",status:model.summarize([report("1.0","playable"),report("2.0.0","blocked")],"2.0.0").status},
  {id:"testing",status:"testing"}, {id:"unknown",status:"unknown"}
];
const sortedGroups = [...gameGroups].sort(model.compareGameGroups);
assert.ok(sortedGroups.slice(0,6).every(group=>group.status==="playable"));
assert.deepEqual(sortedGroups.map(group=>group.id),[
  ...Array.from({length:7},(_,i)=>`playable-${i}`),"testing","legacy-blocked","current-blocked","unknown"
]);
assert.equal(gameGroups[0].id,"legacy-blocked","display sorting must not mutate source order");

// Default cards prioritize numeric ForgePlay versions, then publication order,
// not game registration order, status, or whether a test date was supplied.
const orderReports = [
  {id:"older",gameId:"older",...report("2.9","playable"),launchPlatform:"steam"},
  {id:"newer",gameId:"newer",...report("2.10","blocked"),launchPlatform:"steam"},
  {id:"initial",gameId:"followup",...report("1.0","blocked"),launchPlatform:"steam"},
  {id:"dated",gameId:"dated",...report("2.2.1","playable"),launchPlatform:"steam"},
  {id:"undated",gameId:"undated",...report("2.2.1","blocked"),testedAt:null,launchPlatform:"steam"},
  {id:"followup",gameId:"followup",...report("2.2.1","playable"),testedAt:null,launchPlatform:"steam"},
  {id:"other-platform",gameId:"followup",...report("2.0","blocked"),launchPlatform:"battlenet"},
  {id:"unknown",gameId:"unknown",...report(null,"playable"),launchPlatform:"steam"},
  {id:"development",gameId:"development",...report("development","playable"),launchPlatform:"steam"}
];
const orderFixture = {
  games:["older","newer","followup","dated","undated","unknown","development"].map(id=>({id,titles:{en:id}})),
  reports:orderReports,currentRelease:{marketingVersion:"2.2.1"}
};
const orderBefore = JSON.stringify(orderFixture);
const ordered = model.platformGroups(orderFixture);
assert.deepEqual(Array.from(ordered,group=>group.key),[
  "newer:steam","older:steam","followup:steam","undated:steam","dated:steam",
  "followup:battlenet","development:steam","unknown:steam"
]);
assert.equal(ordered[2].status,"playable");
assert.equal(ordered[2].reports.length,2,"old failure history must remain");
assert.equal(ordered[3].status,"blocked","ordering must not change the current assessment");
assert.deepEqual(Array.from(model.platformGroups(orderFixture,"steam"),group=>group.key),
  Array.from(ordered.filter(group=>group.launchPlatform==="steam"),group=>group.key));
assert.equal(JSON.stringify(orderFixture),orderBefore,"ordering must not mutate source records");
const unified = model.gameGroups(orderFixture);
assert.equal(unified.length, orderFixture.games.length);
assert.equal(new Set(unified.map(group => group.game.id)).size, unified.length);
assert.deepEqual(Array.from(unified, group => group.key), ["newer","older","followup","undated","dated","development","unknown"]);
assert.equal(unified.find(group => group.key === "followup").reports.length, 3);
assert.deepEqual(Array.from(model.gameGroups(orderFixture,"battlenet"), group => group.status), ["blocked"]);
const gameLevel = model.gameGroups({...merged,currentRelease:readJSON("current-release.json")});
assert.equal(gameLevel.length, merged.games.length, "one card per game");
assert.equal(new Set(gameLevel.flatMap(group => group.reports.map(report => report.id))).size, merged.reports.length);
for (const platform of model.platforms) {
  const filtered = model.gameGroups({...merged,currentRelease:readJSON("current-release.json")},platform);
  assert.equal(new Set(filtered.map(group => group.game.id)).size,filtered.length);
  assert.ok(filtered.every(group => group.reports.every(report => model.platformOf(report) === platform)));
}
assert.equal(model.compareGameGroups({sortVersion:"2.2",latestReportIndex:1,status:"playable"},
  {sortVersion:"2.2.0",latestReportIndex:1,status:"playable"}),0);

const baseV3 = base;
const webV3 = additions;
const beforeV3 = JSON.stringify([baseV3, webV3]);
const classified = model.merge(baseV3, webV3);
assert.equal(classified.schemaVersion,3);
assert.equal(classified.reports.length,baseV3.reports.length+webV3.reports.length);
assert.equal(JSON.stringify([baseV3,webV3]),beforeV3,"merging must not mutate source catalogs");
const fixture = {...baseV3, games:[{id:"fixture",titles:{en:"Fixture",ko:"검증용"}}],
  currentRelease:{marketingVersion:"2.0.0"}, reports:[
    {...report("1.2","playable"), id:"steam-report", gameId:"fixture", launchPlatform:"steam"},
    {...report("2.0.0","blocked"), id:"bnet-report", gameId:"fixture", launchPlatform:"battlenet"},
    {...report("2.0.0","testing"), id:"vr-report", gameId:"fixture", testProfileId:null, launchPlatform:"vr"},
    {...report("2.0.0","playable"), id:"unknown-report", gameId:"fixture", launchPlatform:"unknown"}
  ]};
const emptyV3 = {...webV3,testProfiles:[],reports:[],notePatches:[]};
const joined = model.merge(fixture,emptyV3);
const byPlatform = new Map(model.platformGroups(joined).map(group=>[group.launchPlatform,group]));
assert.equal(byPlatform.get("steam").summary.tone,"green");
assert.equal(byPlatform.get("battlenet").summary.tone,"red");
assert.equal(byPlatform.get("vr").summary.tone,"yellow");
assert.equal(byPlatform.get("vr").reports[0].id,"vr-report");
assert.equal(model.platformOf({launchPlatform:"vr"}),"vr");
assert.equal(model.platformLabel("vr",key=>key),"VR");
assert.equal(byPlatform.get("steam").reports.length,1);
assert.equal(new Set([...byPlatform.values()].map(group=>group.key)).size,4);
assert.deepEqual(Array.from(model.platformGroups(joined,"steam"),group=>group.launchPlatform),["steam"]);
assert.deepEqual(Array.from(model.platformGroups(joined,"vr"),group=>group.key),["fixture:vr"]);
assert.deepEqual(Array.from(model.platforms),["steam","battlenet","epic","stove","exe","vr","unknown"]);
const vrSupplement = model.merge({...fixture,reports:[]},{...emptyV3,reports:[fixture.reports[2]]});
assert.equal(model.platformGroups(vrSupplement,"vr").length,1,"website-only VR reports use the same grouping");
assert.equal(model.platformGroups(joined,"epic").length,0);
assert.equal(new Set(model.platformGroups(joined).filter(group=>group.status==="playable").map(group=>group.game.id)).size,1);
assert.equal(model.platformOf({gameId:"fixture"}),"unknown","legacy missing platform must never inherit Steam");
for (const launchPlatform of [undefined,null,"Steam","VR","unsupported"]) {
  assert.throws(()=>model.merge({...fixture,reports:[{...fixture.reports[0],launchPlatform}]},emptyV3));
}
assert.throws(()=>model.merge(fixture,{...emptyV3,schemaVersion:1}));
assert.throws(()=>model.platformGroups(joined,"invalid"));
for (const revision of [0,1,9007199254740991]) {
  assert.equal(model.merge({...fixture,revision},emptyV3).revision,revision);
}
for (const revision of [null,true,"1",-1,0.5,9007199254740992]) {
  assert.throws(()=>model.merge({...fixture,revision},emptyV3));
}

const referenceBase = {
  schemaVersion: 2,
  updatedAt: "2099-01-01",
  games: [{id: "fixture-game"}],
  testProfiles: [{id: "fixture-profile"}],
  reports: [{id: "fixture-report", gameId: "fixture-game", testProfileId: "fixture-profile", status: "playable"}]
};
const referenceSupplement = {schemaVersion: 1, updatedAt: "2099-01-01", testProfiles: [], reports: []};
assert.throws(() => model.merge(referenceBase, {...referenceSupplement, testProfiles: [{id: "fixture-profile"}]}));
assert.throws(() => model.merge(referenceBase, {...referenceSupplement, reports: [referenceBase.reports[0]]}));
assert.throws(() => model.merge(referenceBase, {
  ...referenceSupplement,
  reports: [{id: "new-report", gameId: "missing-game", testProfileId: "fixture-profile", status: "playable"}]
}));
JS

if [[ -e "$ROOT_DIR/.git" ]]; then
  require_regular_file "$ROOT_DIR/docs/update-check-contract.md"
  require_regular_file "$ROOT_DIR/docs/compatibility-catalog-consumer-contract.md"
  require_snippet "$ROOT_DIR/docs/update-check-contract.md" 'https://facta-leopard.github.io/ForgePlay/site-data/current-release.json'
  require_snippet "$ROOT_DIR/docs/update-check-contract.md" '`CFBundleVersion`'
  require_snippet "$ROOT_DIR/docs/update-check-contract.md" '`buildNumber`'
  require_snippet "$ROOT_DIR/docs/update-check-contract.md" '업데이트 확인 실패'
  require_snippet "$ROOT_DIR/docs/update-check-contract.md" 'Developer ID 서명, Apple 공증'
  require_snippet "$ROOT_DIR/docs/update-check-contract.md" '`releases/latest`'
  require_snippet "$ROOT_DIR/docs/update-check-contract.md" '`compatibility-games.json`'
  require_snippet "$ROOT_DIR/docs/compatibility-catalog-consumer-contract.md" 'https://facta-leopard.github.io/ForgePlay/site-data/compatibility-games.json'
  require_snippet "$ROOT_DIR/docs/compatibility-catalog-consumer-contract.md" '`site-data/current-release.json`'
  require_snippet "$ROOT_DIR/docs/compatibility-catalog-consumer-contract.md" '`updatedAt`과 검증된 JSON payload의 SHA-256'
  require_snippet "$ROOT_DIR/docs/compatibility-catalog-consumer-contract.md" '같은 `updatedAt`, 다른 payload'
  require_snippet "$ROOT_DIR/docs/compatibility-catalog-consumer-contract.md" '`catalogRevision`'
  require_snippet "$ROOT_DIR/docs/compatibility-catalog-consumer-contract.md" '기존 캐시 보존'
  require_regular_file "$ROOT_DIR/.github/ISSUE_TEMPLATE/compatibility-report.yml"
  require_regular_file "$ROOT_DIR/.github/FUNDING.yml"
  require_snippet "$ROOT_DIR/.github/ISSUE_TEMPLATE/compatibility-report.yml" 'name: Compatibility report'
  require_snippet "$ROOT_DIR/.github/ISSUE_TEMPLATE/compatibility-report.yml" 'label: Reviewed diagnostics'
  require_snippet "$ROOT_DIR/.github/ISSUE_TEMPLATE/compatibility-report.yml" 'id: launch_platform'
  require_snippet "$ROOT_DIR/.github/ISSUE_TEMPLATE/compatibility-report.yml" 'label: Launch platform / 실행 플랫폼'
  require_snippet "$ROOT_DIR/.github/ISSUE_TEMPLATE/compatibility-report.yml" '        - Steam'
  require_snippet "$ROOT_DIR/.github/ISSUE_TEMPLATE/compatibility-report.yml" '        - Battle.net'
  require_snippet "$ROOT_DIR/.github/ISSUE_TEMPLATE/compatibility-report.yml" '        - Epic Games'
  require_snippet "$ROOT_DIR/.github/ISSUE_TEMPLATE/compatibility-report.yml" '        - STOVE'
  require_snippet "$ROOT_DIR/.github/ISSUE_TEMPLATE/compatibility-report.yml" '        - .EXE (Direct EXE launch / EXE 직접 실행)'
  require_snippet "$ROOT_DIR/.github/ISSUE_TEMPLATE/compatibility-report.yml" '        - VR (ForgePlay VR)'
  require_snippet "$ROOT_DIR/.github/ISSUE_TEMPLATE/compatibility-report.yml" '        - Unknown / Not sure (알 수 없음)'
  require_snippet "$ROOT_DIR/.github/ISSUE_TEMPLATE/compatibility-report.yml" 'id: forgeplay_version'
  require_snippet "$ROOT_DIR/.github/ISSUE_TEMPLATE/compatibility-report.yml" 'id: game_version'
  require_snippet "$ROOT_DIR/.github/ISSUE_TEMPLATE/compatibility-report.yml" 'This field is optional.'
  require_snippet "$ROOT_DIR/.github/FUNDING.yml" 'github:'
  require_snippet "$ROOT_DIR/.github/FUNDING.yml" 'facta-leopard'
fi

for forbidden_phrase in \
  "Download now" \
  "Game Mode activates normally" \
  "ForgePlay is entirely GPL" \
  "Developer ID and Mac App Store availability as separate distribution channels" \
  "App Store Connect submission" \
  "sandbox runtime QA" \
  "Apple review" \
  "does not host Apple GPTK"; do
  if grep -Fq "$forbidden_phrase" \
    "$ROOT_DIR/index.html" "$ROOT_DIR/why.html" "$ROOT_DIR/license.html" \
    "$ROOT_DIR/privacy.html" "$ROOT_DIR/support.html" "$ROOT_DIR/compatibility.html" \
    "$ROOT_DIR/updates.html"; then
    fail "public site must not contain inaccurate or retired wording: $forbidden_phrase"
  fi
done

for retired_release_phrase in \
  "within days" \
  "PLANNED WITHIN DAYS" \
  "NO PUBLIC DOWNLOAD YET" \
  "며칠 내" \
  "다운로드할 수 없습니다" \
  "数日以内" \
  "数日内" \
  "in wenigen Tagen" \
  "unos días" \
  "quelques jours"; do
  if grep -Fiq "$retired_release_phrase" \
    "$ROOT_DIR/index.html" "$ROOT_DIR/site.js" \
    "$ROOT_DIR/site-data/announcements-full.json"; then
    fail "public site contains retired pre-release wording: $retired_release_phrase"
  fi
done

for retired_license_phrase in \
  "Open code stays open. Separate rights stay clear." \
  "열린 코드는 열려 있게. 다른 권리는 분명하게." \
  "Offener Code bleibt offen. Getrennte Rechte bleiben klar." \
  "El código abierto sigue abierto. Los demás derechos, bien delimitados." \
  "Le code ouvert reste ouvert. Les autres droits restent clairement séparés." \
  "オープンなコードは、オープンなまま。別の権利は明確に。" \
  "开放的代码，始终开放。其他权利，边界清晰。" \
  "開放的程式碼，持續開放。其他權利，界線清楚。"; do
  if grep -Fq "$retired_license_phrase" \
    "$ROOT_DIR/index.html" "$ROOT_DIR/license.html" "$ROOT_DIR/site.js"; then
    fail "public site contains retired license wording: $retired_license_phrase"
  fi
done

node - "$ROOT_DIR" <<'VRJS'
const fs=require('node:fs'),path=require('node:path'),vm=require('node:vm'),assert=require('node:assert/strict');
const root=process.argv[2],context={window:{}};
vm.runInNewContext(fs.readFileSync(path.join(root,'site-assets/guide-vr.js'),'utf8'),context);
const {initial,transition:T,locked,bitrate,validCode,demoCode}=context.window.ForgePlayVRDemo;
let s=initial();assert.equal(s.mode,'combined');assert.equal(s.controller,'mac');assert.equal(s.quality,1600);
assert.equal(s.foveation,false);assert.equal(s.autoPlay,false);assert.equal(s.macPrepared,false);assert.equal(s.visionPrepared,false);
assert.equal(T(s,'steam').steam,false);assert.equal(T(s,'play').tracking,false);assert.equal(T(s,'connect').connected,false);
assert.equal(T(s,'environment','shared').environment,null);assert.equal(T(s,'prepare').listening,false);
s=T(s,'acknowledge');assert.equal(s.macPrepared,true);
s=T(s,'environment','shared');s=T(s,'mode','hands');s=T(s,'controller','vision');s=T(s,'quality',1280);
assert.equal(bitrate(1280),40);assert.equal(bitrate(1600),60);assert.equal(bitrate(1920),85);
s=T(s,'rate',30);assert.equal(s.rate,30);assert.equal(T(s,'rate',999).rate,30);
s=T(s,'prepare');assert.equal(locked(s),false);assert.equal(T(s,'connect').connected,false);
s=T(s,'device','vision');s=T(s,'acknowledge');s=T(s,'selectMac');assert.equal(T(s,'connect').connected,false);
assert.equal(validCode('wrong'),false);assert.equal(validCode('DEMO-1234 DEMO-5678 DEMO-9012 DEMO-3456'),true);
s={...s,pairCode:demoCode};s=T(s,'connect');assert.equal(s.tracking,false);assert.equal(s.immersive,false);assert.equal(s.steam,false);assert.ok(locked(s));
assert.equal(T(s,'mode','gamepad').mode,'hands');assert.equal(T(s,'quality',1920).quality,1280);
const viewOnly=T(s,'play');assert.ok(viewOnly.tracking&&viewOnly.immersive&&!viewOnly.steam,'Opening the VR view must not launch Steam');
s=T(s,'steam');s=T(s,'play');assert.ok(s.tracking&&s.steam&&s.immersive&&s.hasPlayed);s=T(s,'game');assert.ok(s.game);
assert.equal(T(s,'environment',null).environment,'shared');
const stopped=T(s,'forceStop');assert.ok(stopped.connected&&stopped.tracking);assert.equal(stopped.steam,false);assert.equal(stopped.game,false);
let home=T(s,'home');assert.ok(home.home&&!home.immersive&&!home.tracking&&home.connected&&home.steam&&home.game);
home=T(home,'reopenVision');assert.equal(home.home,false);assert.equal(home.immersive,false);home=T(home,'play');assert.ok(home.immersive);
assert.equal(T(home,'foveation').foveation,false);assert.equal(T(T(home,'home'),'foveation').foveation,true);
const ended=T(s,'stop');assert.ok(!ended.connected&&!ended.listening&&!ended.tracking&&!ended.steam);assert.ok(ended.remembered);assert.equal(ended.environment,'shared');assert.equal(ended.mode,'hands');
const paired=T(T(T(ended,'device','mac'),'prepare'),'device','vision');assert.ok(paired.connected);assert.equal(paired.tracking,false);const forgotten=T(paired,'resetPairing');assert.ok(!forgotten.connected&&!forgotten.remembered&&!forgotten.immersive);assert.equal(forgotten.environment,'shared');
const automatic=T(T(T(T(ended,'autoPlay'),'device','mac'),'prepare'),'device','vision');assert.ok(automatic.connected&&automatic.immersive);
assert.equal(T(T(initial(),'acknowledge'),'environment','own').environment,'own');assert.equal(T(initial(),'quality',9999).quality,1600);
assert.equal(s.steam,true,'state transitions must not mutate their input');
const strings=JSON.parse(fs.readFileSync(path.join(root,'site-data/guide-vr-copy.json'),'utf8'));
for(const key of ['heroSteam','heroConnect','heroPair','heroRemembered','heroTracking','heroReady','heroPlay'])assert.ok(strings.strings[key]&&strings.strings[key+'Body']);
for(const key of ['start','prefix','installation','input','display','audio','connection','finish'])assert.ok(strings.strings['topic'+key]&&strings.strings['guide'+key]);
console.log('VR guide state/lifecycle checks passed.');
VRJS

printf 'Static site verification passed.\n'
