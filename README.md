# 🔥 Ragebait

**AI-Powered Comeback Generator for iOS**

Ragebait is an iOS custom keyboard extension that analyzes screenshot conversations and generates savage or clever AI responses using Claude Vision API.

## Features

- 🎯 **Screenshot Analysis**: Automatically grabs your latest screenshot
- 🤖 **Claude Vision AI**: Powered by Anthropic's Claude Sonnet 4.5
- 💣 **NUCLEAR Mode**: Maximum chaos, savage and unhinged responses
- ✨ **WIN Mode**: Clever, intelligent comebacks that make you look good
- 🎚️ **Pettiness Slider**: Adjust intensity from 1 (mild) to 10 (nuclear warfare)
- ⚡ **Instant Insert**: Tap to insert response directly into any messaging app
- 🔒 **Privacy First**: API key stored locally, never leaves your device

## How It Works

1. Take a screenshot of your conversation
2. Switch to Ragebait keyboard (globe key)
3. Select mode: NUCLEAR or WIN
4. Tap ANALYZE
5. Choose from 3 AI-generated responses
6. Tap to insert into your conversation
7. Never leave your messaging app

## Requirements

- iOS 16.0+
- Xcode 14.0+
- Anthropic API key ([Get one here](https://console.anthropic.com))
- Apple Developer account (for device testing)
- Physical iPhone (keyboard extensions don't work in simulator)

## Setup

### Quick Start

1. **Clone the repository**:
   ```bash
   git clone https://github.com/ojaskandy/ragebait.git
   cd ragebait
   ```

2. **Follow the setup guide**:
   See [SETUP_GUIDE.md](SETUP_GUIDE.md) for detailed Xcode project setup instructions.

3. **Build and run on your iPhone**:
   - Open Xcode project
   - Connect iPhone
   - Build and run (Cmd+R)

4. **Enable the keyboard**:
   - Go to Settings → General → Keyboard → Keyboards
   - Add "Ragebait"
   - Enable "Allow Full Access" (required for photos + network)

## Project Structure

```
ragebait/
├── Ragebait/                   # Main container app
│   ├── RagebaitApp.swift      # App entry point
│   └── Views/                 # Onboarding + Settings UI
├── RagebaitKeyboard/          # Keyboard extension (THE product)
│   ├── KeyboardViewController.swift  # Core keyboard logic
│   ├── Views/                 # SwiftUI keyboard UI
│   ├── Services/              # API + Photos managers
│   └── Models/                # Data models
└── Shared/                    # Code shared between targets
    ├── Config/                # Environment configuration
    └── Extensions/            # App Group UserDefaults
```

## Architecture

### Two Targets

1. **Container App** (`com.ragebait.app`):
   - Minimal UI for onboarding and settings
   - User opens once to configure, rarely after
   - Shares data via App Group

2. **Keyboard Extension** (`com.ragebait.app.keyboard`):
   - The actual product
   - Custom SwiftUI UI
   - Screenshot detection
   - Claude Vision API integration
   - Text insertion

### Key Technologies

- **SwiftUI**: Modern UI framework
- **UIInputViewController**: Keyboard extension base
- **PHPhotoLibrary**: Screenshot detection
- **Claude Vision API**: AI response generation
- **App Groups**: Data sharing between targets
- **URLSession**: Async network requests

## Configuration

### App Group

Both targets share data via App Group: `group.ragebait.shared`

Stored data:
- API key
- Selected mode (NUCLEAR/WIN)
- Pettiness level (1-10)

### Environment Variables

API key is stored in `.env` file (gitignored):

```
ANTHROPIC_API_KEY=sk-ant-xxxxx
```

For production, key is stored in App Group UserDefaults (set via main app).

## Permissions

### Required Permissions

1. **Full Access** (keyboard extension):
   - Required for network requests and photo library access
   - User must enable in Settings → Keyboards → Ragebait

2. **Photo Library Access**:
   - Requested from keyboard extension (not main app)
   - Required to fetch latest screenshot

## API Integration

### Claude Vision API

- **Endpoint**: `https://api.anthropic.com/v1/messages`
- **Model**: `claude-sonnet-4-20250514`
- **Input**: Base64-encoded JPEG screenshot + text prompt
- **Output**: JSON array of 3 response strings

### Prompt Engineering

The system prompts adapt based on:
- **Mode**: NUCLEAR (savage) vs WIN (clever)
- **Pettiness Level**: 1-10 scale affecting response intensity

Responses are:
- 1-3 sentences max
- Match conversation tone
- Progressively more intense
- Directly insertable into text field

## Testing

### Simulator (Limited)

✅ Can test:
- Main app UI
- Onboarding flow
- Settings persistence

❌ Cannot test:
- Keyboard functionality
- Photo access
- Network requests from keyboard

### Physical Device (Required)

**Full testing checklist**:
1. ✅ App installs and launches
2. ✅ Keyboard appears in Settings
3. ✅ Full Access can be enabled
4. ✅ Keyboard appears via globe key
5. ✅ Photo permission requested
6. ✅ Screenshot detected
7. ✅ API call succeeds
8. ✅ 3 responses appear
9. ✅ Tap to insert works

## Known Issues & Limitations

1. **Keyboard Memory Limit**: ~50MB (images compressed to 0.8 quality)
2. **Network Timeout**: 30 seconds for API calls
3. **Photo Permission**: Must be granted from keyboard, not main app
4. **Simulator**: Keyboard extensions don't work in simulator
5. **Full Access**: Required for all functionality

## Troubleshooting

### Keyboard not appearing
- Delete app and reinstall
- Check bundle identifier: `com.ragebait.app.keyboard`
- Verify Info.plist configuration

### Photos access denied
- Enable "Allow Full Access" in keyboard settings
- Check NSPhotoLibraryUsageDescription in Info.plist

### API calls failing
- Verify API key in settings
- Check Full Access is enabled
- Ensure network connectivity
- Check Xcode console for errors

### App Group not syncing
- Verify suiteName matches exactly in both targets
- Delete app and reinstall
- Check entitlements configuration

## Development

### Building

```bash
# Clean build
Product → Clean Build Folder (Cmd+Shift+K)

# Build
Product → Build (Cmd+B)

# Run on device
Product → Run (Cmd+R)
```

### Debugging

View keyboard logs:
1. Xcode → Window → Devices and Simulators
2. Select your iPhone
3. Open Console
4. Filter for "Ragebait"

## Deployment

### TestFlight

1. Archive the app
2. Upload to App Store Connect
3. Submit for TestFlight beta testing
4. Invite testers via email

### App Store

**Requirements**:
- Privacy Policy (required for Full Access keyboards)
- App Store screenshots
- App description explaining Full Access need
- Photo usage justification

## Contributing

This is a personal project, but issues and PRs are welcome!

## License

MIT License - see LICENSE file for details

## Credits

- **AI Model**: Claude Sonnet 4.5 by [Anthropic](https://www.anthropic.com)
- **Inspiration**: Cupidly keyboard
- **Developer**: Ojas Kandhare

## Support

For issues, questions, or feedback:
- Open an issue on GitHub
- Check [SETUP_GUIDE.md](SETUP_GUIDE.md) for detailed instructions

---

**⚠️ Disclaimer**: Use responsibly. Ragebait generates savage comebacks - use at your own risk. Not responsible for relationships destroyed by NUCLEAR mode responses.
