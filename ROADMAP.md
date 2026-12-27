# Roadmap & Project Status

## Current Status: Beta (Pre-Release)

This project is currently in **beta/pre-release** status. It requires:
- iOS 27 (released September 14, 2026)
- Xcode 27
- Physical iPhone with Developer Mode enabled
- Network Extensions capability (requires paid Apple Developer account)

## Known issues

- **#18, pairing:** fails with "Connection was invalidated". Setup now shows the failure category. The cause is unknown.
- **#20, sign-in:** some users get `unsupported_country_region_territory`. Skydive now explains the error. The cause is unknown. See [Troubleshooting sign-in](Docs/sign-in-issues.md).
- **#11, text input:** typing is limited to 1 to 32 printable US-ASCII characters.

## Development Environment

### Required Tools
```bash
# Install via Homebrew
brew install git python3 xcodegen ripgrep rust

# Install Rust
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh

# Install Xcode 27 (requires Apple Developer account)
# Download from https://developer.apple.com/xcode/
```

### Build Commands
```bash
# Quick build test
bash Scripts/build-macos.sh

# Run all tests
swift test
swift test --package-path Runtime

# Individual component tests
python3 Scripts/test-bootstrap.py
```

## Architecture Overview

```
┌─────────────────────────────────────────────────────────────┐
│                    Skydive for iOS                           │
├─────────────────────────────────────────────────────────────┤
│  SwiftUI + Metal UI Layer                                    │
│  ┌─────────────────────────────────────────────────────────┐│
│  │  WebRTC Communication Layer                             ││
│  │  - Audio streaming to OpenAI                            ││
│  │  - Screen capture (screenshots)                         ││
│  │  - Command delivery                                     ││
│  └─────────────────────────────────────────────────────────┘│
│                                                              │
│  CellUse Core Package (Swift Package)                         │
│  ├─ CellUse: Observation/Action protocol                    │
│  ├─ CellUseTunnel: Packet tunnel provider (optional)         │
│  └─ CellUseRuntime: PhoneProbe adapter                     │
│                                                              │
│  DeviceHub: Device communication bridge                     │
│  (embedded, checksum-verified patches)                      │
└─────────────────────────────────────────────────────────────┘
```

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for development guidelines.

## Security Considerations

⚠️ **Important**: This app streams your screen and microphone to OpenAI.

- Review [Privacy](README.md#privacy-and-control) section before installing
- Only use with trusted devices
- Be aware of data sharing policies
- Review [Third-Party Notices](THIRD_PARTY_NOTICES.md) for dependencies

## Support

- ⭐ Star the repository if you find it useful
- 🐛 Report bugs via GitHub Issues (check existing issues first)
- 💬 Feature requests welcome via GitHub Discussions (coming soon)

## License

Apache License 2.0 - See [LICENSE](LICENSE) for details.

This is an unofficial project and is not endorsed by OpenAI or Apple.