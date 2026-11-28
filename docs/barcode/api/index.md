---
layout: doc
title: "API reference — TerraFluent.Barcode API"
description: "API reference for TerraFluent.Barcode: every public type and member of the TerraFluent.Barcode namespace, generated from the XML documentation."
permalink: /docs/barcode/api/
doc_section: Barcode docs
doc_section_url: /docs/
doc_nav: barcode
source_url: https://github.com/sahebansari/TerraFluent.Barcode/blob/main/docs/api/index.md
---

# API reference

Everything lives in the `TerraFluent.Barcode` namespace. These pages are generated from the
XML documentation comments in the source, so they always match the released package.

The types you will use most:

| Type | What it is |
| --- | --- |
| [Barcodes](/docs/barcode/api/barcodes/) | Static entry point: one method per symbology, each returning a builder. |
| [BarcodeBuilder](/docs/barcode/api/barcodebuilder/) | Fluent builder: options, styles and every output method. |
| [IBarcodeGenerator](/docs/barcode/api/ibarcodegenerator/) / [BarcodeGenerator](/docs/barcode/api/barcodegenerator/) | Injectable, mockable service for dependency injection. |
| [BarcodeOptions](/docs/barcode/api/barcodeoptions/) | Default options for `BarcodeGenerator`. |
| [BarcodeColor](/docs/barcode/api/barcodecolor/) | An RGB colour, with hex parsing and the WCAG contrast check. |
| [BarcodeMatrix](/docs/barcode/api/barcodematrix/) | The encoded modules, for custom rendering. |

Every type in the namespace is listed below.

### Classes

 [BarcodeBuilder](/docs/barcode/api/barcodebuilder/)

Fluent configuration and output for one barcode. Configuration methods
return the same builder; output methods (<code>To...</code>, <a href="/docs/barcode/api/barcodebuilder/#TerraFluent_Barcode_BarcodeBuilder_WriteTo_System_IO_Stream_TerraFluent_Barcode_BarcodeImageFormat_">BarcodeBuilder.WriteTo</a>,
<a href="/docs/barcode/api/barcodebuilder/#TerraFluent_Barcode_BarcodeBuilder_Save_System_String_">BarcodeBuilder.Save</a>) can be called any number of times.

 [BarcodeGenerator](/docs/barcode/api/barcodegenerator/)

Default <a href="/docs/barcode/api/ibarcodegenerator/">IBarcodeGenerator</a>, built on <a href="/docs/barcode/api/barcodes/">Barcodes</a>. It
holds no state besides its default options, so one instance can be shared
(register it as a singleton).

 [BarcodeImageFormatExtensions](/docs/barcode/api/barcodeimageformatextensions/)

Helpers for <a href="/docs/barcode/api/barcodeimageformat/">BarcodeImageFormat</a>.

 [BarcodeMatrix](/docs/barcode/api/barcodematrix/)

The encoded symbol as a grid of dark/light modules, before any scaling,
colouring or quiet zone. A linear (1D) barcode is a single row; a QR code
is a square. Useful for custom renderers.

 [BarcodeOptions](/docs/barcode/api/barcodeoptions/)

Settings used by <a href="/docs/barcode/api/ibarcodegenerator/">IBarcodeGenerator</a>. Every property is optional;
a <a href="https://learn.microsoft.com/dotnet/csharp/language-reference/keywords/null">null</a> or <a href="https://learn.microsoft.com/dotnet/csharp/language-reference/builtin-types/bool">false</a> value keeps the default
that <a href="/docs/barcode/api/barcodebuilder/">BarcodeBuilder</a> uses. Settings that only apply to some
symbologies (for example <a href="/docs/barcode/api/barcodeoptions/#TerraFluent_Barcode_BarcodeOptions_Height">BarcodeOptions.Height</a> or <a href="/docs/barcode/api/barcodeoptions/#TerraFluent_Barcode_BarcodeOptions_QrErrorCorrection">BarcodeOptions.QrErrorCorrection</a>)
are ignored for the others, so one instance can serve every type.

 [Barcodes](/docs/barcode/api/barcodes/)

Entry point. Pick a symbology, configure it fluently, then ask for the
output you need:

<pre><code class="lang-csharp">byte[] png = Barcodes.Code128("ABC-12345").Height(60).ToPng();
string svg = Barcodes.QrCode("https://terrafluent.dev").ErrorCorrection(QrErrorCorrectionLevel.H).ToSvg();
string uri = Barcodes.Ean13("590123412345").ToDataUri(BarcodeImageFormat.Png);</code></pre>

 [ContactCard](/docs/barcode/api/contactcard/)

The details of a person or business, written as a vCard by
<a href="/docs/barcode/api/qrpayload/#TerraFluent_Barcode_QrPayload_Contact_TerraFluent_Barcode_ContactCard_">QrPayload.Contact</a> so that a phone's camera offers to save the
contact. Set at least <a href="/docs/barcode/api/contactcard/#TerraFluent_Barcode_ContactCard_FirstName">ContactCard.FirstName</a>, <a href="/docs/barcode/api/contactcard/#TerraFluent_Barcode_ContactCard_LastName">ContactCard.LastName</a> or
<a href="/docs/barcode/api/contactcard/#TerraFluent_Barcode_ContactCard_Organization">ContactCard.Organization</a>; every other property is optional.

 [QrPayload](/docs/barcode/api/qrpayload/)

Builds the text that phone cameras and scanner apps act on: a contact to
save, a Wi-Fi network to join, a link, an email, a text message, a call or
a GS1 Digital Link. Each helper validates its input and escapes it the way
the format requires, then returns a string to pass to
<a href="/docs/barcode/api/barcodes/#TerraFluent_Barcode_Barcodes_QrCode_System_String_">Barcodes.QrCode</a> (or any other 2D symbology):

<pre><code class="lang-csharp">byte[] png = Barcodes.QrCode(QrPayload.Wifi("Home", "correct horse battery")).ToPng();
string svg = Barcodes.QrCode(QrPayload.Email("hello@example.com", subject: "Hi")).ToSvg();
string url = QrPayload.Gs1DigitalLink(("01", "09501101530003"), ("10", "ABC123"));</code></pre>

### Structs

 [BarcodeColor](/docs/barcode/api/barcodecolor/)

An opaque RGB colour used for bars/modules and the background.

### Interfaces

 [IBarcodeGenerator](/docs/barcode/api/ibarcodegenerator/)

Barcode generation as a service, for dependency injection and mocking in tests.
Register the default implementation once:

<pre><code class="lang-csharp">services.AddSingleton&lt;IBarcodeGenerator&gt;(new BarcodeGenerator(new BarcodeOptions { HumanReadableText = true }));</code></pre>

Implementations are thread-safe.

### Enums

 [BarcodeImageFormat](/docs/barcode/api/barcodeimageformat/)

Output image formats.

 [BarcodeType](/docs/barcode/api/barcodetype/)

The barcode symbologies supported by TerraFluent.Barcode.

 [DataMatrixShape](/docs/barcode/api/datamatrixshape/)

Which Data Matrix symbol shapes may be chosen.

 [GradientDirection](/docs/barcode/api/gradientdirection/)

Direction of a foreground colour gradient, measured across the symbol (quiet zone excluded).

 [QrErrorCorrectionLevel](/docs/barcode/api/qrerrorcorrectionlevel/)

QR code error-correction level: how much of the symbol can be damaged and still read.

 [QrEyeStyle](/docs/barcode/api/qreyestyle/)

How the three large corner squares (finder patterns, or "eyes") of a QR code are drawn.

 [QrModuleStyle](/docs/barcode/api/qrmodulestyle/)

How the data modules (the small squares) of a QR code are drawn.

 [WifiSecurity](/docs/barcode/api/wifisecurity/)

How a Wi-Fi network is secured, for <a href="/docs/barcode/api/qrpayload/#TerraFluent_Barcode_QrPayload_Wifi_System_String_System_String_TerraFluent_Barcode_WifiSecurity_System_Boolean_">QrPayload.Wifi</a>.
