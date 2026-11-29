---
layout: doc
title: "Roadmap — C# Barcode Docs"
description: "These are planned. Micro QR, rMQR, GS1 DataBar, USPS Intelligent Mail, Aztec, ITF-14, Codabar, MaxiCode and the MCP server have shipped; see Barcode types."
permalink: /docs/barcode/roadmap/
doc_section: Barcode docs
doc_section_url: /docs/
doc_nav: barcode
source_url: https://github.com/sahebansari/TerraFluent.Barcode/blob/main/docs/roadmap.md
---

# Roadmap

These are planned. Micro QR, rMQR, GS1 DataBar, USPS Intelligent Mail, Aztec, ITF-14, Codabar, MaxiCode and the [MCP server](https://github.com/sahebansari/TerraFluent.Barcode/tree/main/src/TerraFluent.Barcode.Mcp) have shipped; see [Barcode types](/docs/barcode/barcode-types/).

## Reading

`TerraFluent.Barcode.Reader` reads every format the library writes, at any rotation, from PNG and
JPEG files and camera photos; see [Reading barcodes](/docs/barcode/reading/). Still to come: stacked GS1 DataBar,
rMQR Kanji segments, MaxiCode ECI character sets, and reassembling structured append.

## Smaller items

- QR code Kanji mode and structured append.
- Data Matrix C40, Text and EDIFACT compaction.
- ITF-14 bearer bars.
- Aztec runes and structured append; MaxiCode ECI and structured append.
- GS1 DataBar Stacked, Stacked Omnidirectional and Expanded Stacked.

Changes in each release are listed in the
[changelog](https://github.com/sahebansari/TerraFluent.Barcode/blob/main/CHANGELOG.md). Ideas and
requests are welcome as [GitHub issues](https://github.com/sahebansari/TerraFluent.Barcode/issues).
