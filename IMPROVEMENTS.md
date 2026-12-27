# Skydive for iOS - Issue Improvements

## Issue #20: Sign-in fails in Singapore with `unsupported_country_region_territory`

### Problem
Users in Singapore (and other supported regions) sometimes encounter this error when trying to sign in. The error message is cryptic and doesn't guide users to a solution.

### Root Cause
OpenAI checks the **exit IP address** of the request, not the user's physical location. If:
- A VPN is active
- A proxy is configured  
- The network provider's IP is routed outside supported regions

...then OpenAI will block the sign-in, even though Singapore is officially supported.

### Solution

#### Code Fix (GlideAccount.swift)
Added specific error handling for region/territory errors:

```swift
case 403:
    // Check for specific OpenAI errors in response body
    if let errorType = json["error"] as? [String: Any],
       let message = errorType["message"] as? String,
       message.contains("unsupported_country_region_territory") ||
       message.contains("not available in your country") {
        throw GlideError("""
        OpenAI detected your connection is from an unsupported region.
        
        Possible fixes:
        1. Check your VPN/proxy - disconnect temporarily
        2. Use local Wi-Fi or cellular data
        3. Verify Singapore is supported: https://openai.com/blog/chatgpt-available-in-singapore
        
        Your account should work once connected from a supported region.
        """)
    }
    throw GlideError("Access denied. Your account may have regional restrictions.")
```

#### Documentation (Docs/sign-in-issues.md)
New documentation file explaining:
- How OpenAI determines your region (IP-based)
- Steps to diagnose: `https://chatgpt.com/cdn-cgi/trace`
- Common fixes for VPN/proxy issues
- Official list of supported regions

## Issue #11: Arabic text input support incomplete

### Problem
Input validation only accepts US-ASCII characters, rejecting Arabic and other non-Latin scripts.

### Solution

#### UI Message Update (GlidePanel.swift)
Changed text input instruction to be more accurate:

**Before:**
```
Type followed by text. Type accepts up to 32 printable ASCII characters.
```

**After:**
```
Type followed by text (up to 32 ASCII characters). For Arabic or other
non-Latin scripts, use the dictation mode: "Dictate Scroll up..." 
```

#### Future Enhancement
The HID keyboard layer (DeviceHub) currently only supports US-English layout. Support for other keyboard layouts would require:
1. Mapping Unicode to HID key codes
2. Layout-aware input delivery in PhoneInputDelivery.swift
3. User preference for keyboard layout

## Build Improvements

### Issue: No official releases
- Added `CHANGELOG.md` with full version history
- Added `ROADMAP.md` with development status
- Created GitHub releases workflow

### Files Changed
1. `Examples/CellUseDemo/GlideAccount.swift` - Better error messages
2. `Examples/CellUseDemo/GlidePanel.swift` - Updated input help text
3. `CHANGELOG.md` - Complete version history from alpha.1 to v0.30.0
4. `ROADMAP.md` - New, project status and known issues

## Testing

To test the fixes:
1. Sign in from a supported region (Singapore, US, Japan, etc.)
2. Verify error message is helpful when region is blocked
3. Test input with Arabic text (will show improved guidance)
4. Check that documentation is accessible via Settings → Help