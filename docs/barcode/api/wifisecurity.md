---
layout: doc
title: "WifiSecurity enum — TerraFluent.Barcode API"
description: "How a Wi-Fi network is secured, for QrPayload.Wifi. Part of the TerraFluent.Barcode API reference for .NET."
permalink: /docs/barcode/api/wifisecurity/
doc_section: Barcode docs
doc_section_url: /docs/
doc_nav: barcode
source_url: https://github.com/sahebansari/TerraFluent.Barcode/blob/main/docs/api/wifisecurity.md
---

# Enum WifiSecurity

Namespace: [TerraFluent.Barcode](/docs/barcode/api/)  
Assembly: TerraFluent.Barcode.dll  

How a Wi-Fi network is secured, for <a href="/docs/barcode/api/qrpayload/#TerraFluent_Barcode_QrPayload_Wifi_System_String_System_String_TerraFluent_Barcode_WifiSecurity_System_Boolean_">QrPayload.Wifi</a>.

```csharp
public enum WifiSecurity
```

## Fields

<a id="TerraFluent_Barcode_WifiSecurity_Wpa"></a>`Wpa = 0` 

WPA, WPA2 or WPA3 Personal (a shared passphrase). The default.

<a id="TerraFluent_Barcode_WifiSecurity_Wep"></a>`Wep = 1` 

WEP, the obsolete scheme some old access points still use.

<a id="TerraFluent_Barcode_WifiSecurity_None"></a>`None = 2` 

An open network with no password.
