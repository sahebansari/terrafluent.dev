"""Tidy the mirrored Barcode docs. Run by mirror-barcode-docs.sh; safe to re-run.

- Drops the Microsoft Learn links the API generator builds for tuple fields (they 404).
- Raises API headings so levels are not skipped.
- Lengthens very short API page descriptions.
- Gives guide images their width and height, so pages don't jump while loading.
"""
import re
import struct
import xml.etree.ElementTree as ET
from pathlib import Path

SITE = Path(__file__).resolve().parent.parent
DOCS = SITE / "docs" / "barcode"
TUPLE_LINK = re.compile(r"\[(\w+)\]\(https://learn\.microsoft\.com/dotnet/api/system\.valuetuple[^)]*\)")
IMAGE = re.compile(r"!\[[^\]]*\]\((/assets/img/barcode/[^)\s]+)\)(?!\{)")
SUFFIX = " Part of the TerraFluent.Barcode API reference for .NET."


def size(path):
    data = path.read_bytes()
    if path.suffix == ".svg":
        root = ET.fromstring(data)
        return int(float(root.get("width"))), int(float(root.get("height")))
    if path.suffix == ".png":
        return struct.unpack(">II", data[16:24])
    i = 2  # JPEG: walk the segments to the start-of-frame marker
    while i < len(data):
        marker, length = data[i + 1], struct.unpack(">H", data[i + 2 : i + 4])[0]
        if marker in (0xC0, 0xC1, 0xC2):
            height, width = struct.unpack(">HH", data[i + 5 : i + 9])
            return width, height
        i += 2 + length
    raise ValueError(f"no size found in {path}")


def add_size(match):
    width, height = size(SITE / match.group(1).lstrip("/"))
    return f'{match.group(0)}{{: width="{width}" height="{height}"}}'


def lengthen(match):
    text = match.group(1)
    if len(text) >= 70 or text.endswith(SUFFIX):
        return match.group(0)
    return f'description: "{text}{SUFFIX}"'


def raise_headings(text, is_index):
    if is_index:
        return re.sub(r"(?m)^### ", "## ", text)
    # The sections above the first "## " (Inheritance, Implements...) come out as h4.
    head, sep, tail = text.partition("\n## ")
    return re.sub(r"(?m)^#### ", "## ", head) + sep + tail


def rewrite(path, change):
    old = path.read_bytes().decode("utf-8")
    new = change(old)
    if new != old:
        path.write_bytes(new.encode("utf-8"))


for page in DOCS.glob("*.md"):
    rewrite(page, lambda t: IMAGE.sub(add_size, t))
for page in (DOCS / "api").glob("*.md"):
    rewrite(page, lambda t: raise_headings(
        re.sub(r'(?m)^description: "(.*)"(?=\r?$)', lengthen, TUPLE_LINK.sub(r"\1", t)),
        page.name == "index.md"))
rewrite(SITE / "llms-full.txt", lambda t: TUPLE_LINK.sub(r"\1", t))
