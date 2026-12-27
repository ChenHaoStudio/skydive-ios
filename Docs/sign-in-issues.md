# Troubleshooting sign-in

## `unsupported_country_region_territory`

OpenAI refused the sign-in request with a region error. Skydive shows an explanation when it receives this response, but it can't change OpenAI's decision.

1. Check [OpenAI's supported countries](https://help.openai.com/articles/7947663-chatgpt-and-openai-api-supported-countries).
2. Turn off any VPN, proxy or iCloud Private Relay and try again.
3. Try another network, such as cellular data instead of Wi-Fi.

[Issue #20](https://github.com/JuanQuenga/skydive-ios/issues/20) reports this error in Singapore, a supported country, without a VPN and on cellular data. Its cause is still unknown, so these steps may not resolve it.

When reporting the problem, include the HTTP status, error code, iOS version and Skydive build. Leave out your IP address, account details and tokens.

## Other sign-in errors

- **Sign-in timed out:** start again and finish on OpenAI's page within five minutes.
- **Browser sign-in unavailable:** use the code option.
- **Your sign-in expired:** connect ChatGPT again.
- **Sign-in failed (HTTP ...):** check [OpenAI's status page](https://status.openai.com) and confirm your account has access.
