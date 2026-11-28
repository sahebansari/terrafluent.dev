---
layout: doc
title: "BarcodeImageFormat enum — TerraFluent.Barcode API"
description: "Output image formats."
permalink: /docs/barcode/api/barcodeimageformat/
doc_section: Barcode docs
doc_section_url: /docs/
doc_nav: barcode
source_url: https://github.com/sahebansari/TerraFluent.Barcode/blob/main/docs/api/barcodeimageformat.md
---

# Enum BarcodeImageFormat

Namespace: [TerraFluent.Barcode](/docs/barcode/api/)  
Assembly: TerraFluent.Barcode.dll  

Output image formats.

```csharp
public enum BarcodeImageFormat
```

#### Extension Methods

[BarcodeImageFormatExtensions.ToFileExtension\(BarcodeImageFormat\)](TerraFluent.Barcode.BarcodeImageFormatExtensions.md\#TerraFluent\_Barcode\_BarcodeImageFormatExtensions\_ToFileExtension\_TerraFluent\_Barcode\_BarcodeImageFormat\_), 
[BarcodeImageFormatExtensions.ToMimeType\(BarcodeImageFormat\)](TerraFluent.Barcode.BarcodeImageFormatExtensions.md\#TerraFluent\_Barcode\_BarcodeImageFormatExtensions\_ToMimeType\_TerraFluent\_Barcode\_BarcodeImageFormat\_)

## Fields

<a id="TerraFluent_Barcode_BarcodeImageFormat_Png"></a>`Png = 0` 

Lossless PNG (8-bit RGB). The recommended raster format for barcodes.

<a id="TerraFluent_Barcode_BarcodeImageFormat_Jpeg"></a>`Jpeg = 1` 

Baseline JPEG. Lossy: prefer PNG or SVG unless JPEG is required.

<a id="TerraFluent_Barcode_BarcodeImageFormat_Svg"></a>`Svg = 2` 

Scalable vector graphics (UTF-8 XML).
