#!/usr/bin/env bash
# Convert the TerraFluent.Barcode docs folder into Jekyll pages:
#   guides        -> docs/barcode/<slug>.md      (/docs/barcode/<slug>/)
#   API reference -> docs/barcode/api/<type>.md  (/docs/barcode/api/<type>/)
#   images        -> assets/img/barcode/
# and replace the `barcode:` block of _data/docs.yml and the Barcode part of
# llms-full.txt. mirror-docs.sh calls this last; it can also run on its own.
#
# Unlike the other libraries, the Barcode repo's docs are plain Markdown with
# relative links (they read the same on GitHub), its images are rendered by the
# library itself, and its API pages are generated from the XML doc comments. So
# the whole docs folder is downloaded, not a list of files:
#
#   SCRATCH="${TMPDIR:-/tmp}/terrafluent-docs"
#   rm -rf "$SCRATCH/docs-barcode" && mkdir -p "$SCRATCH/docs-barcode"
#   curl -sfL https://codeload.github.com/sahebansari/TerraFluent.Barcode/tar.gz/main \
#     | tar -xz --strip-components=2 -C "$SCRATCH/docs-barcode" --wildcards '*/docs/*'
#   bash scripts/mirror-barcode-docs.sh
set -euo pipefail

SCRATCH="${TMPDIR:-/tmp}/terrafluent-docs"
SRC="${BARCODE_DOCS:-$SCRATCH/docs-barcode}"
SITE="$(cd "$(dirname "$0")/.." && pwd)"
REPO="https://github.com/sahebansari/TerraFluent.Barcode"
BRANCH=main

DATA_YML="$SITE/_data/docs.yml"
LLMS_FULL="$SITE/llms-full.txt"
LLMS_MARK="# ---------- TerraFluent.Barcode ----------"

# Sidebar order. Add new guides from the Barcode repo's docs/README.md here.
BARCODE_ORDER=(introduction getting-started barcode-types output-formats options styling qr-payloads dependency-injection aspnetcore reading custom-rendering errors-and-limits performance roadmap)

[ -f "$SRC/getting-started.md" ] || { echo "ERROR: $SRC/getting-started.md not found; download the docs first (see the top of this script)." >&2; exit 1; }

# Title and description helpers. A description is the first paragraph after the
# H1 (API pages: after the "Assembly:" line, which is the type's XML summary),
# joined to one line, without Markdown or HTML, cut to 155 characters. Guides
# get hand-written descriptions in _data/seo_descriptions.yml, which wins.
extract_title () { grep -m1 '^# ' "$1" | sed 's/^# //; s/"/\\"/g'; }
extract_desc () { # file start-pattern
  awk -v start="$2" '
    !seen { if ($0 ~ start) seen = 1; next }
    /^[ \t]*$/ { if (para != "") exit; next }
    /^(```|<pre>|#|\||!\[)/ { if (para != "") exit; next }
    { para = para $0 " " }
    END { sub(/ +$/, "", para); print para }
  ' "$1" | sed 's/<[^>]*>//g; s/\\\([()]\)/\1/g; s/\\/\\\\/g; s/`//g; s/\*\*//g; s/\[\([^]]*\)\]([^)]*)/\1/g; s/"/\\"/g; s/  */ /g; s/ *$//' \
    | awk '{ if (length($0) <= 155) print; else { s = substr($0, 1, 155); sub(/ [^ ]*$/, "", s); print s "…" } }'
}

# Relative links -> site URLs. $1: "guide" or "api" (API pages link to each other by file name).
rewrite_links () {
  local kind="$1" file="$2"
  local own='api/'
  [ "$kind" = api ] && own=''
  sed -E \
    -e "s#\]\(${own}index\.md(\#[^)]*)?\)#](/docs/barcode/api/\1)#g" \
    -e "s#\]\(${own}([a-z0-9]+)\.md(\#[^)]*)?\)#](/docs/barcode/api/\1/\2)#g" \
    -e "s#href=\"${own}index\.md(\#[^\"]*)?\"#href=\"/docs/barcode/api/\1\"#g" \
    -e "s#href=\"${own}([a-z0-9]+)\.md(\#[^\"]*)?\"#href=\"/docs/barcode/api/\1/\2\"#g" \
    -e 's#\]\(TerraFluent\.Barcode\.([A-Za-z]+)\.md\\?(\#[^)]*)?\)#](/docs/barcode/api/\L\1\E/\2)#g' \
    -e ':u' -e 's#(\]\(/docs/barcode/api/[a-z]+/\#[^)\\]*)\\_#\1_#' -e 'tu' \
    -e 's#_7bSystem_String_System_String_7d_5b_5d_#_System_String_System_String____#g' \
    -e 's#\]\(README\.md\)#](/docs/barcode/introduction/)#g' \
    -e 's#\]\(([a-z0-9-]+)\.md(\#[^)]*)?\)#](/docs/barcode/\1/\2)#g' \
    -e 's#\]\(\.\./images/#](/assets/img/barcode/#g' \
    -e 's#\]\(images/#](/assets/img/barcode/#g' \
    -e 's#src="images/#src="/assets/img/barcode/#g' \
    -e "s#\]\(\.\./\.\./#](${REPO}/blob/${BRANCH}/#g" \
    -e "s#\]\(\.\./#](${REPO}/blob/${BRANCH}/#g" \
    -e "s#\]\(tools/#](${REPO}/blob/${BRANCH}/docs/tools/#g" \
    "$file"
}

# Front matter values are double-quoted YAML.
front_matter () { # title description permalink source
  printf -- '---\n'
  printf 'layout: doc\n'
  printf 'title: "%s"\n' "$1"
  printf 'description: "%s"\n' "$2"
  printf 'permalink: %s\n' "$3"
  printf 'doc_section: Barcode docs\n'
  printf 'doc_section_url: /docs/\n'
  printf 'doc_nav: barcode\n'
  printf 'source_url: %s\n' "$4"
  printf -- '---\n\n'
}

rm -rf "$SITE/docs/barcode" "$SITE/assets/img/barcode"
mkdir -p "$SITE/docs/barcode/api" "$SITE/assets/img/barcode"
cp "$SRC"/images/* "$SITE/assets/img/barcode/"

# Drop a previous Barcode block (always the last one) before appending the new one.
if [ -f "$DATA_YML" ]; then
  sed -i '/^barcode:/,$d' "$DATA_YML"
fi
echo "barcode:" >> "$DATA_YML"
if [ -f "$LLMS_FULL" ] && grep -qF "$LLMS_MARK" "$LLMS_FULL"; then
  sed -i "/^${LLMS_MARK//\//\\/}\$/,\$d" "$LLMS_FULL"
fi
printf '\n%s\n' "$LLMS_MARK" >> "$LLMS_FULL"

append_llms () { # title url body
  {
    printf '\n\n====================================================================\n'
    printf 'TerraFluent.Barcode — %s\n' "$1"
    printf 'URL: https://terrafluent.dev%s\n' "$2"
    printf '====================================================================\n\n'
    printf '%s\n' "$3"
  } >> "$LLMS_FULL"
}

# ---------- guides ----------
for slug in "${BARCODE_ORDER[@]}"; do
  src="$SRC/$slug.md"
  [ -f "$src" ] || { echo "ERROR: $src missing (listed in BARCODE_ORDER)." >&2; exit 1; }
  title="$(extract_title "$src")"
  desc="$(extract_desc "$src" "^# ")"
  url="/docs/barcode/$slug/"
  body="$(rewrite_links guide "$src")"
  { front_matter "$title — C# Barcode Docs" "$desc" "$url" "$REPO/blob/$BRANCH/docs/$slug.md"; printf '%s\n' "$body"; } > "$SITE/docs/barcode/$slug.md"
  printf '  - title: "%s"\n    url: %s\n' "$title" "$url" >> "$DATA_YML"
  append_llms "$title" "$url" "$body"
  echo "barcode: $slug ('$title')"
done

for src in "$SRC"/*.md; do
  slug="$(basename "$src" .md)"
  [ "$slug" = README ] && continue
  [[ " ${BARCODE_ORDER[*]} " == *" $slug "* ]] || echo "WARNING: $src is not in BARCODE_ORDER and was not mirrored." >&2
done

# ---------- API reference ----------
for src in "$SRC"/api/*.md; do
  name="$(basename "$src" .md)"
  title="$(extract_title "$src")"
  if [ "$name" = index ]; then
    url="/docs/barcode/api/"
    desc="API reference for TerraFluent.Barcode: every public type and member of the TerraFluent.Barcode namespace, generated from the XML documentation."
  else
    url="/docs/barcode/api/$name/"
    # "Class Barcodes" -> "Barcodes class"
    kind="${title%% *}"; type="${title#* }"
    title="$type ${kind,,}"
    desc="$(extract_desc "$src" "^Assembly:")"
    [ -n "$desc" ] || desc="The $title in TerraFluent.Barcode: members, parameters and exceptions."
  fi
  body="$(rewrite_links api "$src")"
  { front_matter "$title — TerraFluent.Barcode API" "$desc" "$url" "$REPO/blob/$BRANCH/docs/api/$name.md"; printf '%s\n' "$body"; } > "$SITE/docs/barcode/api/$name.md"
  append_llms "API: $title" "$url" "$body"
done
printf '  - title: "API Reference"\n    url: /docs/barcode/api/\n' >> "$DATA_YML"
python "$SITE/scripts/fix_barcode_docs.py"
python "$SITE/scripts/update_lastmod.py"

echo "barcode: $(ls "$SITE"/docs/barcode/*.md | wc -l) guides + $(ls "$SITE"/docs/barcode/api/*.md | wc -l) API pages + $(ls "$SITE"/assets/img/barcode | wc -l) images"
