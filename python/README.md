SPF Validator API
============

SPF Validator checks the Sender Policy Framework (SPF) DNS record for a domain to verify if it’s valid and optionally whether a given IP address is authorized to send emails for that domain.


[![PyPI version](https://img.shields.io/pypi/v/apiverve-spfvalidator.svg)](https://pypi.org/project/apiverve-spfvalidator/)

This is a Python wrapper for the [SPF Validator API](https://apiverve.com/marketplace/spfvalidator?utm_source=pypi&utm_medium=referral&utm_content=readme)

---

## Installation

Using `pip`:

```bash
pip install apiverve-spfvalidator
```

Using `pip3`:

```bash
pip3 install apiverve-spfvalidator
```

---

## Configuration

Before using the SPF Validator API client, you have to setup your account and obtain your API Key.
You can get it by signing up at [https://apiverve.com](https://apiverve.com?utm_source=pypi&utm_medium=referral&utm_content=readme)

---

## Quick Start

Here's a simple example to get you started quickly:

```python
from apiverve_spfvalidator.apiClient import SpfvalidatorAPIClient

# Initialize the client with your APIVerve API key
api = SpfvalidatorAPIClient("[YOUR_API_KEY]")

query = { "domain": "myspace.com" }

try:
    # Make the API call
    result = api.execute(query)

    # Print the result
    print(result)
except Exception as e:
    print(f"Error: {e}")
```

---

## Usage

The SPF Validator API documentation is found here: [https://docs.apiverve.com/ref/spfvalidator](https://docs.apiverve.com/ref/spfvalidator?utm_source=pypi&utm_medium=referral&utm_content=readme).
You can find parameters, example responses, and status codes documented here.

### Setup

```python
# Import the client module
from apiverve_spfvalidator.apiClient import SpfvalidatorAPIClient

# Initialize the client with your APIVerve API key
api = SpfvalidatorAPIClient("[YOUR_API_KEY]")
```

---

## Perform Request

Using the API client, you can perform requests to the API.

###### Define Query

```python
query = { "domain": "myspace.com" }
```

###### Simple Request

```python
# Make a request to the API
result = api.execute(query)

# Print the result
print(result)
```

###### Example Response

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

## Error Handling

The API client provides comprehensive error handling through the `SpfvalidatorAPIClientError` exception. Here are some examples:

### Basic Error Handling

```python
from apiverve_spfvalidator.apiClient import SpfvalidatorAPIClient, SpfvalidatorAPIClientError

api = SpfvalidatorAPIClient("[YOUR_API_KEY]")

query = { "domain": "myspace.com" }

try:
    result = api.execute(query)
    print("Success!")
    print(result)
except SpfvalidatorAPIClientError as e:
    print(f"API Error: {e.message}")
    if e.status_code:
        print(f"Status Code: {e.status_code}")
    if e.response:
        print(f"Response: {e.response}")
```

### Handling Specific Error Types

```python
from apiverve_spfvalidator.apiClient import SpfvalidatorAPIClient, SpfvalidatorAPIClientError

api = SpfvalidatorAPIClient("[YOUR_API_KEY]")

query = { "domain": "myspace.com" }

try:
    result = api.execute(query)

    # Check for successful response
    if result.get('status') == 'success':
        print("Request successful!")
        print(result.get('data'))
    else:
        print(f"API returned an error: {result.get('error')}")

except SpfvalidatorAPIClientError as e:
    # Handle API client errors
    if e.status_code == 401:
        print("Unauthorized: Invalid API key")
    elif e.status_code == 429:
        print("Rate limit exceeded")
    elif e.status_code >= 500:
        print("Server error - please try again later")
    else:
        print(f"API error: {e.message}")
except Exception as e:
    # Handle unexpected errors
    print(f"Unexpected error: {str(e)}")
```

### Using Context Manager (Recommended)

The client supports the context manager protocol for automatic resource cleanup:

```python
from apiverve_spfvalidator.apiClient import SpfvalidatorAPIClient, SpfvalidatorAPIClientError

query = { "domain": "myspace.com" }

# Using context manager ensures proper cleanup
with SpfvalidatorAPIClient("[YOUR_API_KEY]") as api:
    try:
        result = api.execute(query)
        print(result)
    except SpfvalidatorAPIClientError as e:
        print(f"Error: {e.message}")
# Session is automatically closed here
```

---

## Advanced Features

### Debug Mode

Enable debug logging to see detailed request and response information:

```python
from apiverve_spfvalidator.apiClient import SpfvalidatorAPIClient

# Enable debug mode
api = SpfvalidatorAPIClient("[YOUR_API_KEY]", debug=True)

query = { "domain": "myspace.com" }

# Debug information will be printed to console
result = api.execute(query)
```

### Manual Session Management

If you need to manually manage the session lifecycle:

```python
from apiverve_spfvalidator.apiClient import SpfvalidatorAPIClient

api = SpfvalidatorAPIClient("[YOUR_API_KEY]")

query = { "domain": "myspace.com" }

try:
    result = api.execute(query)
    print(result)
finally:
    # Manually close the session when done
    api.close()
```

---

## Customer Support

Need any assistance? [Get in touch with Customer Support](https://apiverve.com/contact?utm_source=pypi&utm_medium=referral&utm_content=readme).

---

## Updates
Stay up to date by following [@apiverveHQ](https://twitter.com/apiverveHQ) on Twitter.

---

## Legal

All usage of the APIVerve website, API, and services is subject to the [APIVerve Terms of Service](https://apiverve.com/terms?utm_source=pypi&utm_medium=referral&utm_content=readme) and all legal documents and agreements.

---

## License
Licensed under the MIT License (MIT)

Copyright (&copy;) 2026 APIVerve, and EvlarSoft LLC

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
