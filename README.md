# [SPF Validator API](https://apiverve.com/marketplace/spfvalidator?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)

SPF Validator checks the Sender Policy Framework (SPF) DNS record for a domain to verify if it’s valid and optionally whether a given IP address is authorized to send emails for that domain.

The SPF Validator API provides a simple, reliable way to integrate spf validator functionality into your applications. Built for developers who need production-ready spf validator capabilities without the complexity of building from scratch.

**[View API Details →](https://apiverve.com/marketplace/spfvalidator?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)**

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![API Status](https://img.shields.io/badge/Status-Active-green.svg)](https://apiverve.com/marketplace/spfvalidator?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
[![Method](https://img.shields.io/badge/Method-GET-blue.svg)](#)
[![Platform](https://img.shields.io/badge/Platform-Multi--Platform-orange.svg)](#installation)

**Available on:**
[![npm](https://img.shields.io/badge/npm-CB3837?style=flat&logo=npm&logoColor=white)](https://www.npmjs.com/package/@apiverve/spfvalidator)
[![NuGet](https://img.shields.io/badge/NuGet-004880?style=flat&logo=nuget&logoColor=white)](https://www.nuget.org/packages/APIVerve.API.SPFValidator)
[![PyPI](https://img.shields.io/badge/PyPI-3776AB?style=flat&logo=python&logoColor=white)](https://pypi.org/project/apiverve-spfvalidator/)
[![RubyGems](https://img.shields.io/badge/RubyGems-E9573F?style=flat&logo=rubygems&logoColor=white)](https://rubygems.org/gems/apiverve_spfvalidator)
[![Packagist](https://img.shields.io/badge/Packagist-F28D1A?style=flat&logo=packagist&logoColor=white)](https://packagist.org/packages/apiverve/spfvalidator)
[![Go](https://img.shields.io/badge/Go-00ADD8?style=flat&logo=go&logoColor=white)](#-go)
[![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat&logo=dart&logoColor=white)](https://pub.dev/packages/apiverve_spfvalidator)
[![JitPack](https://img.shields.io/badge/JitPack-2E7D32?style=flat&logo=android&logoColor=white)](#-android-jitpack)

---

## Quick Start

### Using JavaScript

```javascript
async function callSPFValidatorAPI() {
    try {
        const params = new URLSearchParams({
            domain: 'myspace.com'
        });

        const response = await fetch(`https://api.apiverve.com/v1/spfvalidator?${params}`, {
            method: 'GET',
            headers: {
                'x-api-key': 'YOUR_API_KEY_HERE'
            }
        });

        const data = await response.json();
        console.log(data);
    } catch (error) {
        console.error('Error:', error);
    }
}

callSPFValidatorAPI();
```

### Using cURL

```bash
curl -X GET "https://api.apiverve.com/v1/spfvalidator?domain=myspace.com" \
  -H "x-api-key: YOUR_API_KEY_HERE"
```

**Get your API key:** [https://apiverve.com](https://apiverve.com)

**📁 For more examples, see the [examples folder](./examples/)**

---

## Installation

Choose your preferred programming language:

### 📦 NPM (JavaScript/Node.js)

```bash
npm install @apiverve/spfvalidator
```

[**View NPM Package →**](https://www.npmjs.com/package/@apiverve/spfvalidator) | [**Package Code →**](./npm/)

---

### 🔷 NuGet (.NET/C#)

```bash
dotnet add package APIVerve.API.SPFValidator
```

[**View NuGet Package →**](https://www.nuget.org/packages/APIVerve.API.SPFValidator) | [**Package Code →**](./nuget/)

---

### 🐍 Python (PyPI)

```bash
pip install apiverve-spfvalidator
```

[**View PyPI Package →**](https://pypi.org/project/apiverve-spfvalidator/) | [**Package Code →**](./python/)

---

### 💎 Ruby (RubyGems)

```bash
gem install apiverve_spfvalidator
```

[**View RubyGems Package →**](https://rubygems.org/gems/apiverve_spfvalidator) | [**Package Code →**](./ruby/)

---

### 🐘 PHP (Packagist)

```bash
composer require apiverve/spfvalidator
```

[**View Packagist Package →**](https://packagist.org/packages/apiverve/spfvalidator) | [**Package Code →**](./php/)

---

### 🎯 Dart (pub.dev)

```bash
dart pub add apiverve_spfvalidator
```

[**View pub.dev Package →**](https://pub.dev/packages/apiverve_spfvalidator) | [**Package Code →**](./dart/)

---

### 🤖 Android (JitPack)

```gradle
implementation 'com.github.apiverve:spfvalidator-api:1.0.0'
```

[**Package Code →**](./android/)

---

### 🐹 Go

```bash
go get github.com/apiverve/spfvalidator-api/go
```

[**Package Code →**](./go/)

---

## Why Use This API?

| Feature | Benefit |
|---------|---------|
| **Multi-language SDKs** | Native packages for JavaScript, Python, C#, Go, and Android |
| **Simple Integration** | Single API key authentication, consistent response format |
| **Production Ready** | 99.9% uptime SLA, served from 24 global regions |
| **Comprehensive Docs** | Full examples, OpenAPI spec, and dedicated support |

---

## Documentation

- 🏠 **API Home:** [SPF Validator API](https://apiverve.com/marketplace/spfvalidator?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
- 📚 **API Reference:** [docs.apiverve.com/ref/spfvalidator](https://docs.apiverve.com/ref/spfvalidator)
- 📖 **OpenAPI Spec:** [openapi.yaml](./openapi.yaml)
- 💡 **Examples:** [examples/](./examples/)

---

## What Can You Build?

The SPF Validator API is commonly used for:

- **Web Applications** - Add spf validator features to your frontend or backend
- **Mobile Apps** - Native SDKs for Android development
- **Automation** - Integrate with n8n, Zapier, or custom workflows
- **SaaS Products** - Enhance your product with spf validator capabilities
- **Data Pipelines** - Process and analyze data at scale

---

## API Reference

### Authentication
All requests require an API key in the header:
```
x-api-key: YOUR_API_KEY_HERE
```

Get your API key: [https://apiverve.com](https://apiverve.com)

### Response Format

Every APIVerve endpoint returns the same envelope — check `status`, then read `data`:

```json
{
  "status": "ok",
  "error": null,
  "data": { ... }
}
```

### Example Response

A real response from the SPF Validator API:

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "host": "myspace.com",
    "has_spf_record": true,
    "dns_lookups_num": 3,
    "rfc_lookups_num": 3,
    "spf_record": "v=spf1 mx ip4:159.183.178.108 ip4:168.245.30.211 ip4:63.208.226.34 ip4:204.16.32.0/22 ip4:67.134.143.0/24 ip4:216.205.243.0/24 ip4:216.32.181.16 ip4:216.178.32.0/20 ip4:168.235.224.0/24 include:pmta.myspace.com include:spf-00ac0e01.pphosted.com -all",
    "spf_records_list": [
      {
        "origin": "myspace.com",
        "record": "v=spf1 mx ip4:159.183.178.108 ip4:168.245.30.211 ip4:63.208.226.34 ip4:204.16.32.0/22 ip4:67.134.143.0/24 ip4:216.205.243.0/24 ip4:216.32.181.16 ip4:216.178.32.0/20 ip4:168.235.224.0/24 include:pmta.myspace.com include:spf-00ac0e01.pphosted.com -all",
        "chars_num": 249,
        "use_macro": false,
        "domains": [
          "pmta.myspace.com",
          "spf-00ac0e01.pphosted.com"
        ],
        "authorized_ips": {
          "ipv4": [
            "159.183.178.108",
            "168.245.30.211",
            "63.208.226.34",
            "204.16.32.0/22",
            "67.134.143.0/24",
            "216.205.243.0/24",
            "216.32.181.16",
            "216.178.32.0/20",
            "168.235.224.0/24"
          ]
        }
      },
      {
        "origin": "pmta.myspace.com",
        "record": "v=spf1 ip4:34.85.156.5 ip4:35.245.108.108 ip4:34.86.129.193 ip4:34.86.134.94 ip4:34.85.222.234 ip4:34.86.176.234 ip4:34.86.125.212 ip4:34.85.224.60 ip4:34.86.160.49 ip4:35.245.64.166 ip4:35.188.226.11 ip4:34.86.208.228 ip4:34.85.216.144 ip4:35.221.22.153 ip4:34.86.137.108 ip4:34.86.51.35 ip4:34.150.221.40 ip4:34.85.216.70 ip4:34.86.37.191 ip4:34.85.214.215 ip4:35.236.234.82 ip4:34.86.161.241 -all",
        "chars_num": 399,
        "use_macro": false,
        "authorized_ips": {
          "ipv4": [
            "34.85.156.5",
            "35.245.108.108",
            "34.86.129.193",
            "34.86.134.94",
            "34.85.222.234",
            "34.86.176.234",
            "34.86.125.212",
            "34.85.224.60",
            "34.86.160.49",
            "35.245.64.166",
            "35.188.226.11",
            "34.86.208.228",
            "34.85.216.144",
            "35.221.22.153",
            "34.86.137.108",
            "34.86.51.35",
            "34.150.221.40",
            "34.85.216.70",
            "34.86.37.191",
            "34.85.214.215",
            "35.236.234.82",
            "34.86.161.241"
          ]
        }
      },
      {
        "origin": "spf-00ac0e01.pphosted.com",
        "record": "v=spf1 ip4:148.163.145.210 ip4:148.163.141.210",
        "chars_num": 46,
        "use_macro": false,
        "authorized_ips": {
          "ipv4": [
            "148.163.145.210",
            "148.163.141.210"
          ]
        }
      }
    ],
    "domains_extracted": [
      "myspace.com",
      "pmta.myspace.com",
      "spf-00ac0e01.pphosted.com"
    ],
    "authorized_ips": {
      "ipv4": [
        "159.183.178.108",
        "168.245.30.211",
        "63.208.226.34",
        "204.16.32.0/22",
        "67.134.143.0/24",
        "216.205.243.0/24",
        "216.32.181.16",
        "216.178.32.0/20",
        "168.235.224.0/24",
        "34.85.156.5",
        "35.245.108.108",
        "34.86.129.193",
        "34.86.134.94",
        "34.85.222.234",
        "34.86.176.234",
        "34.86.125.212",
        "34.85.224.60",
        "34.86.160.49",
        "35.245.64.166",
        "35.188.226.11",
        "34.86.208.228",
        "34.85.216.144",
        "35.221.22.153",
        "34.86.137.108",
        "34.86.51.35",
        "34.150.221.40",
        "34.85.216.70",
        "34.86.37.191",
        "34.85.214.215",
        "35.236.234.82",
        "34.86.161.241",
        "148.163.145.210",
        "148.163.141.210"
      ],
      "ipv6": []
    },
    "issues_found": [],
    "spf_valid": true,
    "has_issues": false,
    "macros_found": false,
    "ip_pass": false,
    "elapsed_ms": 261,
    "all_qualifier": "fail",
    "effective_all_qualifier": "fail",
    "all_qualifier_source": "myspace.com",
    "risk_score": 5,
    "risk_level": "low"
  }
}
```

---

## Support & Community

- 🏠 **API Home**: [SPF Validator API](https://apiverve.com/marketplace/spfvalidator?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
- 💬 **Support**: [https://apiverve.com/contact](https://apiverve.com/contact)
- 🐛 **Issues**: [GitHub Issues](../../issues)
- 📖 **Documentation**: [https://docs.apiverve.com](https://docs.apiverve.com)
- 🌐 **Website**: [https://apiverve.com](https://apiverve.com)

---

## Contributing

We welcome contributions! Please see [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

---

## Security

For security concerns, please review our [Security Policy](SECURITY.md).

---

## License

This project is licensed under the **MIT License** - see the [LICENSE](LICENSE) file for details.

---

## Acknowledgments

Built with ❤️ by [APIVerve](https://apiverve.com)

Copyright © 2026 APIVerve. All rights reserved.
