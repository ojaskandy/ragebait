# Ragebait iOS Keyboard Extension - Setup Guide

All Swift source files have been created! Now you need to create the Xcode project and configure it properly.

## Part 1: Create Xcode Project

### Step 1: Create New Xcode Project

1. Open **Xcode**
2. Click **Create New Project** (or File → New → Project)
3. Select **iOS** → **App**
4. Click **Next**

### Step 2: Configure Project Settings

- **Product Name**: `Ragebait`
- **Team**: Select your Apple Developer team
- **Organization Identifier**: `com.ragebait`
- **Bundle Identifier**: `com.ragebait.app` (auto-filled)
- **Interface**: **SwiftUI**
- **Language**: **Swift**
- **Storage**: None (uncheck Core Data, Cloud Kit)
- **Include Tests**: Uncheck both

Click **Next**, then save to: `/Users/ojaskandhare/Downloads/ragebait`

**IMPORTANT**: Xcode will create a "Ragebait" folder inside the ragebait directory. That's expected.

### Step 3: Delete Default Files

In the Xcode Navigator, **DELETE** these auto-generated files:
- `ContentView.swift` (we have our own views)
- `RagebaitApp.swift` (we have our own)

## Part 2: Add Existing Files to Main App Target

### Step 4: Add Main App Files

1. Right-click on **Ragebait** folder in Navigator → **Add Files to "Ragebait"...**
2. Navigate to `/Users/ojaskandhare/Downloads/ragebait/Ragebait/`
3. Select:
   - `RagebaitApp.swift`
   - `Views/` folder (with OnboardingView.swift, SettingsView.swift)
4. **Check**: "Copy items if needed" = **NO** (files already in place)
5. **Check**: "Add to targets" = **Ragebait** only
6. Click **Add**

### Step 5: Add Shared Files to Main App Target

1. Right-click on **Ragebait** folder → **Add Files to "Ragebait"...**
2. Navigate to `/Users/ojaskandhare/Downloads/ragebait/Shared/`
3. Select the entire **Shared** folder
4. **Check**: "Copy items if needed" = **NO**
5. **Check**: "Add to targets" = **Ragebait** only
6. **Check**: "Create folder references" (blue folders, not yellow groups)
7. Click **Add**

### Step 6: Add .env File to Main App Target

1. Right-click on **Ragebait** folder → **Add Files to "Ragebait"...**
2. Navigate to `/Users/ojaskandhare/Downloads/ragebait/`
3. Select `.env` file
4. **Check**: "Copy items if needed" = **NO**
5. **Check**: "Add to targets" = **Ragebait** only
6. Click **Add**

## Part 3: Create Keyboard Extension Target

### Step 7: Add Keyboard Extension

1. Click on project name at top of Navigator → Select **Ragebait** project (blue icon)
2. At the bottom of targets list, click **+** button
3. Select **iOS** → **Custom Keyboard Extension**
4. Click **Next**

**Configure:**
- **Product Name**: `RagebaitKeyboard`
- **Team**: Same as main app
- **Language**: Swift
- **Bundle Identifier**: `com.ragebait.app.keyboard` (auto-filled)

Click **Finish**

When prompted "Activate 'RagebaitKeyboard' scheme?", click **Activate**

### Step 8: Delete Default Keyboard Files

Xcode created default keyboard files. **DELETE** these:
- `RagebaitKeyboard/KeyboardViewController.swift` (we have our own)

### Step 9: Add Keyboard Extension Files

1. Right-click on **RagebaitKeyboard** folder → **Add Files to "RagebaitKeyboard"...**
2. Navigate to `/Users/ojaskandhare/Downloads/ragebait/RagebaitKeyboard/`
3. Select ALL subfolders:
   - `KeyboardViewController.swift`
   - `Views/` folder
   - `Services/` folder
   - `Models/` folder
4. **Check**: "Copy items if needed" = **NO**
5. **Check**: "Add to targets" = **RagebaitKeyboard** only
6. Click **Add**

### Step 10: Add Shared Files to Keyboard Extension

1. Right-click on **RagebaitKeyboard** folder → **Add Files to "RagebaitKeyboard"...**
2. Navigate to `/Users/ojaskandhare/Downloads/ragebait/Shared/`
3. Select the entire **Shared** folder
4. **Check**: "Copy items if needed" = **NO**
5. **Check**: "Add to targets" = **RagebaitKeyboard** only
6. **Check**: "Create folder references"
7. Click **Add**

## Part 4: Configure Build Settings

### Step 11: Set Deployment Target (Both Targets)

1. Select **Ragebait** target → **General** tab
2. **Minimum Deployments**: Set to **iOS 16.0**
3. Select **RagebaitKeyboard** target → **General** tab
4. **Minimum Deployments**: Set to **iOS 16.0**

### Step 12: Configure Main App Target

1. Select **Ragebait** target
2. Go to **Signing & Capabilities** tab
3. Enable **Automatically manage signing**
4. Select your **Team**
5. Click **+ Capability** → **App Groups**
6. Click **+** under App Groups
7. Enter: `group.ragebait.shared`
8. Click **OK**

### Step 13: Configure Info.plist for Main App

1. Select **Ragebait** target → **Info** tab
2. Click **+** to add new key
3. Add: **Privacy - Photo Library Usage Description**
4. Value: `Ragebait needs access to your photos to analyze conversation screenshots and generate witty responses.`

### Step 14: Configure Keyboard Extension Target

1. Select **RagebaitKeyboard** target
2. Go to **Signing & Capabilities** tab
3. Enable **Automatically manage signing**
4. Select your **Team**
5. Click **+ Capability** → **App Groups**
6. Click **+** under App Groups
7. Enter: `group.ragebait.shared` (EXACT same as main app)
8. Click **OK**

### Step 15: Configure Info.plist for Keyboard Extension

1. Select **RagebaitKeyboard** target → **Info** tab
2. Find **NSExtension** → **NSExtensionAttributes**
3. Click the **▸** to expand
4. Find **RequestsOpenAccess** key
5. Change value to **YES** ⚠️ **CRITICAL** - This enables network + photo access

6. Add new key at root level (not under NSExtension):
7. Click **+** → **Privacy - Photo Library Usage Description**
8. Value: `The keyboard needs access to analyze your conversation screenshots.`

## Part 5: Add .env to Bundle Resources

### Step 16: Add .env to Main App Bundle

1. Select **Ragebait** target
2. Go to **Build Phases** tab
3. Expand **Copy Bundle Resources**
4. Click **+** button
5. Find and select `.env` file
6. Click **Add**

**Note**: The .env file will be bundled with the app for development. For production, use App Group storage instead.

## Part 6: Build and Test

### Step 17: Build the Project

1. Select **Ragebait** scheme (top left, next to Play button)
2. Select a destination: **iPhone Simulator** (or your device)
3. Click **Build** (Cmd+B)

**Fix any errors** if they appear. Common issues:
- Missing imports → Add `import SwiftUI`, `import UIKit`, etc.
- Target membership → Make sure files are added to correct targets

### Step 18: Test on Simulator (Limited)

You can test the main app on simulator:
1. Click **Run** (Cmd+R)
2. Main app should open
3. Test onboarding flow
4. Test settings

**⚠️ CANNOT TEST KEYBOARD FUNCTIONALITY ON SIMULATOR**

### Step 19: Test on Physical Device (REQUIRED)

**Prerequisites:**
- iPhone with iOS 16+ connected
- Enrolled in Apple Developer Program
- Device added to provisioning profile

**Steps:**
1. Connect iPhone to Mac
2. Select device as build destination
3. Click **Run**
4. App installs and launches

**On iPhone:**
1. Complete onboarding, enter API key
2. Go to **Settings → General → Keyboard → Keyboards**
3. Tap **Add New Keyboard...**
4. Select **Ragebait**
5. Tap **Ragebait** in keyboard list
6. Enable **Allow Full Access** ⚠️ **CRITICAL**
7. Take a screenshot of a conversation (any messaging app)
8. Open iMessage, WhatsApp, or any text app
9. Long-press **Globe icon** (bottom left of keyboard)
10. Select **Ragebait**
11. Select mode: NUCLEAR or WIN
12. Tap **ANALYZE SCREENSHOT**
13. Grant photo permission when prompted
14. Wait for responses
15. Tap a response to insert it

## Part 7: Troubleshooting

### Keyboard Not Showing Up
- Check Bundle Identifier: `com.ragebait.app.keyboard`
- Check Info.plist has `NSExtension` configured
- Delete app, reinstall
- Restart iPhone

### Photos Access Denied
- Enable "Allow Full Access" in keyboard settings
- Check Info.plist has photo permission key
- Permission prompt appears from keyboard, not main app

### API Calls Failing
- Verify Full Access is enabled
- Check API key in main app settings
- Check network connectivity
- Look at Xcode console: Window → Devices and Simulators → Select device → Open Console

### App Group Not Syncing
- Verify suiteName: `group.ragebait.shared` is EXACT in both targets
- Check both entitlements files
- Delete app, reinstall

### Build Errors
- Clean build folder: Product → Clean Build Folder (Cmd+Shift+K)
- Delete DerivedData: ~/Library/Developer/Xcode/DerivedData/Ragebait-*
- Restart Xcode

## Part 8: Git Commit and Push

Once everything builds successfully:

```bash
cd /Users/ojaskandhare/Downloads/ragebait
git add .
git commit -m "Initial Ragebait iOS keyboard extension

- Complete iOS keyboard extension with Claude Vision API integration
- Main container app with onboarding and settings
- Keyboard extension with NUCLEAR and WIN modes
- Photo library screenshot detection
- App Group data sharing
- SwiftUI custom keyboard UI

Ready for physical device testing."

git push -u origin main
```

## Next Steps

1. **Test thoroughly on physical device**
2. **Adjust prompt engineering** in ClaudeAPIService.swift if responses aren't good
3. **Polish UI** if needed
4. **Add error handling** for edge cases
5. **Prepare for TestFlight** when ready

## File Structure (Final)

```
ragebait/
├── .gitignore
├── .env (gitignored, contains API key)
├── .env.example (committed to repo)
├── SETUP_GUIDE.md (this file)
├── Ragebait.xcodeproj/ (created by Xcode)
├── Ragebait/ (Xcode creates this)
│   ├── RagebaitApp.swift
│   ├── Views/
│   │   ├── OnboardingView.swift
│   │   └── SettingsView.swift
│   ├── Assets.xcassets/
│   ├── Info.plist (Xcode generates)
│   └── Ragebait.entitlements (Xcode generates)
├── RagebaitKeyboard/ (Xcode creates this)
│   ├── KeyboardViewController.swift
│   ├── Views/
│   │   ├── KeyboardView.swift
│   │   ├── ModeToggleView.swift
│   │   └── ResponseCardView.swift
│   ├── Services/
│   │   ├── PhotosManager.swift
│   │   ├── ClaudeAPIService.swift
│   │   └── AppGroupManager.swift
│   ├── Models/
│   │   ├── ResponseMode.swift
│   │   └── ClaudeResponse.swift
│   ├── Info.plist (Xcode generates)
│   └── RagebaitKeyboard.entitlements (Xcode generates)
└── Shared/
    ├── Config/
    │   └── EnvConfig.swift
    └── Extensions/
        └── UserDefaults+AppGroup.swift
```

## Success Criteria Checklist

- ✅ Xcode project builds without errors
- ✅ Main app runs on simulator
- ✅ Keyboard extension builds
- ✅ App installs on physical iPhone
- ✅ Keyboard appears in Settings → Keyboards
- ✅ Full Access can be enabled
- ✅ Keyboard appears when globe key pressed
- ✅ ANALYZE button fetches latest screenshot
- ✅ Claude API returns 3 responses
- ✅ Tapping response inserts text
- ✅ Settings sync between app and keyboard

You're all set! Let me know if you encounter any issues during setup.
