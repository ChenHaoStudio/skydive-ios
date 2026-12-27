# Fork improvements

| Issue | Change | Still open |
|---|---|---|
| [#20](https://github.com/JuanQuenga/skydive-ios/issues/20) Region error at sign-in | Detects the region refusal in API responses and checks the authorization page before opening the browser | Cause unknown. Not tested against a real refusal |
| [#18](https://github.com/JuanQuenga/skydive-ios/issues/18) Pairing fails | Shows the failure category when setup fails | Not reproduced or fixed |
| [#11](https://github.com/JuanQuenga/skydive-ios/issues/11) Arabic text | Explains why text is rejected and states the ASCII limit | Non-ASCII typing isn't implemented |

`Scripts/test-login.sh` covers region error detection and the browser sign-in loopback. The pairing and text changes need an Xcode 27 build and a physical iPhone to verify.
