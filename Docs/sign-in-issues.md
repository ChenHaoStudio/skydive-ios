# Troubleshooting Sign-in Issues

## Sign-in fails with "unsupported_country_region_territory" or "not available in your country"

This error means OpenAI detected your connection is from an unsupported region, even though you may be physically in Singapore.

### Why This Happens

OpenAI checks the **exit IP address** of your request, not your physical location. This can differ when:

1. **VPN is active** - Your IP exits through the VPN server's country
2. **Proxy is configured** - Corporate or personal proxy routing
3. **Network routing** - Your ISP's IP is registered outside supported regions

Singapore is officially supported, but your exit IP may be blocked.

### Quick Fixes

**Before you start:** Singapore (🇸🇬) is officially supported by OpenAI.

1. **Disconnect VPN** - Turn off any VPN apps (NordVPN, ExpressVPN, etc.)
2. **Check your IP** - Visit https://www.whatismyip.com/ and verify it shows Singapore
3. **Use cellular data** - Try switching to mobile data instead of Wi-Fi
4. **Restart network** - Toggle Airplane Mode on/off, then reconnect

### Diagnose Your IP

Open a browser and visit:

```
https://chatgpt.com/cdn-cgi/trace
```

Check these fields:
- `ip=` - Your exit IP address
- `loc=` - Your detected location

If `loc=` is NOT Singapore, your exit IP is being detected as another country.

### Common Scenarios

| Scenario | Solution |
|----------|----------|
| VPN connected | Disconnect until after sign-in |
| Corporate network | Use cellular data or personal hotspot |
| Hotel/Airport Wi-Fi | Router may have shared IP from different region |
| Device in Singapore but IP shows elsewhere | Contact ISP or use different network |

### Official Documentation

- [Supported Countries](https://openai.com/blog/chatgpt-available-in-singapore)
- [OpenAI Help Center: Unsupported Countries](https://help.openai.com/articles/7947663-chatgpt-and-openai-api-supported-countries)

## Sign-in fails with HTTP 403 (general)

If you don't see the region-specific message:

1. Check [status.openai.com](https://status.openai.com) for outages
2. Verify your ChatGPT account has Skydive access enabled
3. Clear browser cookies: Settings → Safari → Clear History and Website Data

## Sign-in times out or gets stuck

1. Keep the app in foreground during sign-in
2. Don't force-close the browser window
3. Check you're entering the code correctly (case-sensitive)

## After successful sign-in

If you see "Access denied" after signing in:

1. The token may have region restrictions based on account creation
2. Try signing in from a different network
3. Contact OpenAI support about account-region mismatch