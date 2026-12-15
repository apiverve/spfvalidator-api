# SPF Validator API - PHP Package

SPF Validator checks the Sender Policy Framework (SPF) DNS record for a domain to verify if it’s valid and optionally whether a given IP address is authorized to send emails for that domain.

## Installation

Install via Composer:

```bash
composer require apiverve/spfvalidator
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```php
<?php

require_once 'vendor/autoload.php';

use APIVerve\Spfvalidator\Client;

// Initialize the client
$client = new Client('YOUR_API_KEY');

// Make a request
$response = $client->execute(['domain' => 'myspace.com']);

// Print the response
print_r($response);
```


### Error Handling

```php
use APIVerve\Spfvalidator\Client;
use APIVerve\Spfvalidator\Exceptions\APIException;
use APIVerve\Spfvalidator\Exceptions\ValidationException;

try {
    $response = $client->execute(['domain' => 'myspace.com']);
    print_r($response['data']);
} catch (ValidationException $e) {
    echo "Validation error: " . implode(', ', $e->getErrors());
} catch (APIException $e) {
    echo "API error: " . $e->getMessage();
    echo "Status code: " . $e->getStatusCode();
}
```

### Debug Mode

```php
// Enable debug logging
$client = new Client(
    apiKey: 'YOUR_API_KEY',
    debug: true
);
```

## Example Response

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

## Requirements

- PHP 7.4 or higher
- Guzzle HTTP client

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/spfvalidator?utm_source=packagist&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/spfvalidator?utm_source=php&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/spfvalidator?utm_source=php&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This package is available under the [MIT License](LICENSE).
