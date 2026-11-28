---
layout: doc
title: "GradientDirection enum — TerraFluent.Barcode API"
description: "Direction of a foreground colour gradient, measured across the symbol (quiet zone excluded)."
permalink: /docs/barcode/api/gradientdirection/
doc_section: Barcode docs
doc_section_url: /docs/
doc_nav: barcode
source_url: https://github.com/sahebansari/TerraFluent.Barcode/blob/main/docs/api/gradientdirection.md
---

# Enum GradientDirection

Namespace: [TerraFluent.Barcode](/docs/barcode/api/)  
Assembly: TerraFluent.Barcode.dll  

Direction of a foreground colour gradient, measured across the symbol (quiet zone excluded).

```csharp
public enum GradientDirection
```

## Fields

<a id="TerraFluent_Barcode_GradientDirection_Horizontal"></a>`Horizontal = 0` 

Start colour on the left, end colour on the right.

<a id="TerraFluent_Barcode_GradientDirection_Vertical"></a>`Vertical = 1` 

Start colour at the top, end colour at the bottom.

<a id="TerraFluent_Barcode_GradientDirection_Diagonal"></a>`Diagonal = 2` 

Start colour at the top-left corner, end colour at the bottom-right corner.

<a id="TerraFluent_Barcode_GradientDirection_Radial"></a>`Radial = 3` 

Start colour in the centre, end colour at the corners.
