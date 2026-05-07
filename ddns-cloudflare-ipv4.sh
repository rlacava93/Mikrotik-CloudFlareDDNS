############################
# USER CONFIGURATION
############################
:local wanInterface "pppoe-out1"
:local cfDomain     "subdomain.your-domain.com"
:local cfZoneId     "ZONE_ID"
:local cfRecordId   "RECORD_ID"
:local cfToken      "API_TOKEN_WITH_DNS_EDIT_PERMISSIONS"

############################
# INTERNAL VARIABLES
############################
:local currentIP
:local dnsIP

############################
# Get current public IP
############################
:set currentIP [/ip address get [find interface=$wanInterface] address]
:set currentIP [:pick $currentIP 0 [:find $currentIP "/"]]

############################
# Resolve current Cloudflare record
############################
:do {
    :set dnsIP [:resolve $cfDomain]
} on-error={
    :log error ("Cloudflare: DNS resolution failed for " . $cfDomain)
    :return
}

############################
# Compare & update Cloudflare
############################
:if ($currentIP != $dnsIP) do={

    :log info ("Cloudflare: updating " . $cfDomain . " from " . $dnsIP . " to " . $currentIP)

    :do {
        /tool fetch \
            url=("https://api.cloudflare.com/client/v4/zones/" . $cfZoneId . "/dns_records/" . $cfRecordId) \
            http-method=patch \
            http-header-field=("Authorization: Bearer " . $cfToken . ",Content-Type: application/json") \
            http-data=("{\"content\":\"" . $currentIP . "\"}") \
            keep-result=no
            
        :log info "Cloudflare: update sent successfully"
    } on-error={
        :log error "Cloudflare: failed to send update via API"
    }

} else={
    :log info ("Cloudflare: no update needed, IP " . $currentIP)
}