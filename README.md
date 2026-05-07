# CloudFlare DDNS Script for MikroTik (RouterOS 7+)

A **simple, scheduler-safe CloudFlare Dynamic DNS script** for MikroTik routers running **RouterOS 7+**.

This script:
- Detects your public IP directly from a WAN interface (PPPoE, DHCP, etc.)
- Resolves the current DNS record
- Updates CloudFlare DNS Record **only when the IP actually changes**
- Does **not** use files (no permission issues with Scheduler)
---

## Features

- Scheduler-safe (no file writes)
- Works with PPPoE and static WAN interfaces
- Avoids unnecessary updates
- No dependency on MikroTik IP Cloud
- Clean single-section configuration
---

## Requirements

- MikroTik RouterOS **7.0 or newer**
- A public IPv4 address on the WAN interface
- A CloudFlare account with API Token configured see here: https://developers.cloudflare.com/fundamentals/api/get-started/create-token/
--> Recommendation: use DNS Update template for permissions
- Zone ID and Account ID
--> From account home access the domain to use
    On the Domain Overview, go down, at the bottom right you'll see the API section, where you can identify Account ID and Zone ID.
- Record ID
--> Recommendation: create the DNS Record on the web and obtain the details from Postman, using this https://developers.cloudflare.com/api/resources/dns/subresources/records/methods/list 

---

## Configuration

Only edit the **USER CONFIGURATION** section at the top of the script:

```
USER CONFIGURATION
:local wanInterface "pppoe-out1"
:local cfDomain     "subdomain.your-domain.com"
:local cfZoneId     "ZONE_ID"
:local cfRecordId   "RECORD_ID"
:local cfToken      "API_TOKEN_WITH_DNS_EDIT_PERMISSIONS"
```
### Paste the script into the mikrotik
From WinBox:
    Go to System/Scripts and create a new script
        - Set a name
        - Set permissions to read, policy and test

### Create a Scheduler
From WinBox:
    Go to System/Scheduler
    Create a new scheduler
    Assign permissions to read, policy and test
    Set an interval 
    Set "OnEvent" with the script name (case sensitive!)

