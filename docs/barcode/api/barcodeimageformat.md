---
layout: doc
title: "BarcodeImageFormat enum — TerraFluent.Barcode API"
description: "Output image formats. Part of the TerraFluent.Barcode API reference for .NET."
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

## Extension Methods

[BarcodeImageFormatExtensions.ToFileExtension\(BarcodeImageFormat\)](/docs/barcode/api/barcodeimageformatextensions/#TerraFluent_Barcode_BarcodeImageFormatExtensions_ToFileExtension_TerraFluent_Barcode_BarcodeImageFormat_), 
[BarcodeImageFormatExtensions.ToMimeType\(BarcodeImageFormat\)](/docs/barcode/api/barcodeimageformatextensions/#TerraFluent_Barcode_BarcodeImageFormatExtensions_ToMimeType_TerraFluent_Barcode_BarcodeImageFormat_)

## Fields

<a id="TerraFluent_Barcode_BarcodeImageFormat_Png"></a>`Png = 0` 

Lossless PNG (8-bit RGB). The recommended raster format for barcodes.

<a id="TerraFluent_Barcode_BarcodeImageFormat_Jpeg"></a>`Jpeg = 1` 

Baseline JPEG. Lossy: prefer PNG or SVG unless JPEG is required.

<a id="TerraFluent_Barcode_BarcodeImageFormat_Svg"></a>`Svg = 2` 

Scalable vector graphics (UTF-8 XML).
