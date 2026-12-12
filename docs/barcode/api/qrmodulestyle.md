---
layout: doc
title: "QrModuleStyle enum — TerraFluent.Barcode API"
description: "How the data modules (the small squares) of a QR code are drawn. Part of the TerraFluent.Barcode API reference for .NET."
permalink: /docs/barcode/api/qrmodulestyle/
doc_section: Barcode docs
doc_section_url: /docs/
doc_nav: barcode
source_url: https://github.com/sahebansari/TerraFluent.Barcode/blob/main/docs/api/qrmodulestyle.md
---

# Enum QrModuleStyle

Namespace: [TerraFluent.Barcode](/docs/barcode/api/)  
Assembly: TerraFluent.Barcode.dll  

How the data modules (the small squares) of a QR code are drawn.

```csharp
public enum QrModuleStyle
```

## Fields

<a id="TerraFluent_Barcode_QrModuleStyle_Square"></a>`Square = 0` 

Plain squares (the default).

<a id="TerraFluent_Barcode_QrModuleStyle_Rounded"></a>`Rounded = 1` 

Squares with softly rounded corners.

<a id="TerraFluent_Barcode_QrModuleStyle_Dots"></a>`Dots = 2` 

Circles.

<a id="TerraFluent_Barcode_QrModuleStyle_Connected"></a>`Connected = 3` 

Squares that join up with their neighbours and round only their outer
corners, giving smooth, flowing shapes.
