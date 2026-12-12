---
layout: doc
title: "BarcodeImageFormatExtensions class — TerraFluent.Barcode API"
description: "Helpers for BarcodeImageFormat. Part of the TerraFluent.Barcode API reference for .NET."
permalink: /docs/barcode/api/barcodeimageformatextensions/
doc_section: Barcode docs
doc_section_url: /docs/
doc_nav: barcode
source_url: https://github.com/sahebansari/TerraFluent.Barcode/blob/main/docs/api/barcodeimageformatextensions.md
---

# Class BarcodeImageFormatExtensions

Namespace: [TerraFluent.Barcode](/docs/barcode/api/)  
Assembly: TerraFluent.Barcode.dll  

Helpers for <a href="/docs/barcode/api/barcodeimageformat/">BarcodeImageFormat</a>.

```csharp
public static class BarcodeImageFormatExtensions
```

## Inheritance

[object](https://learn.microsoft.com/dotnet/api/system.object) ← 
[BarcodeImageFormatExtensions](/docs/barcode/api/barcodeimageformatextensions/)

## Methods

### <a id="TerraFluent_Barcode_BarcodeImageFormatExtensions_FromFilePath_System_String_"></a> FromFilePath\(string\)

Infers the format from a file path's extension (<code>.png</code>, <code>.jpg</code>/<code>.jpeg</code>, <code>.svg</code>).

```csharp
public static BarcodeImageFormat FromFilePath(string path)
```

#### Parameters

`path` [string](https://learn.microsoft.com/dotnet/api/system.string)

#### Returns

 [BarcodeImageFormat](/docs/barcode/api/barcodeimageformat/)

#### Exceptions

 [ArgumentException](https://learn.microsoft.com/dotnet/api/system.argumentexception)

The extension is missing or not recognised.

### <a id="TerraFluent_Barcode_BarcodeImageFormatExtensions_ToFileExtension_TerraFluent_Barcode_BarcodeImageFormat_"></a> ToFileExtension\(BarcodeImageFormat\)

Gets the usual file extension of the format, including the dot, e.g. <code>.png</code>.

```csharp
public static string ToFileExtension(this BarcodeImageFormat format)
```

#### Parameters

`format` [BarcodeImageFormat](/docs/barcode/api/barcodeimageformat/)

#### Returns

 [string](https://learn.microsoft.com/dotnet/api/system.string)

### <a id="TerraFluent_Barcode_BarcodeImageFormatExtensions_ToMimeType_TerraFluent_Barcode_BarcodeImageFormat_"></a> ToMimeType\(BarcodeImageFormat\)

Gets the MIME type of the format, e.g. <code>image/png</code>.

```csharp
public static string ToMimeType(this BarcodeImageFormat format)
```

#### Parameters

`format` [BarcodeImageFormat](/docs/barcode/api/barcodeimageformat/)

#### Returns

 [string](https://learn.microsoft.com/dotnet/api/system.string)
