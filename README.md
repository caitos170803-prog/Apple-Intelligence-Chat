# Apple Intelligence Chat

A SwiftUI chat app that sends messages to the OpenAI Responses API, so it can answer on devices that do not support Apple's on-device Foundation Models, including iPhone 13.

## Features

- OpenAI cloud responses, with the current conversation sent as context
- API key saved in the device Keychain, not in the source code or UserDefaults
- Adjustable response temperature and system instructions
- Liquid Glass interface for iOS 26+

## Requirements

- iOS/iPadOS/macOS 26.0+
- Xcode 26.0 or newer
- Internet access and an OpenAI API key with API billing enabled

## Setup

1. Install and open the app.
2. Open Settings, add an OpenAI API key, and tap **Save key**.
3. Start a chat. The app sends the current chat history and system instructions to the OpenAI API.

API usage is billed separately from ChatGPT and Codex subscriptions. The app requests `store: false`; chat history remains in app memory and is cleared when the app is closed or a new chat is started. Keep the API key private. This personal client sends requests directly from the iPhone; a server-side proxy is preferable for a publicly distributed app.

## Build

```bash
git clone https://github.com/PallavAg/Apple-Intelligence-Chat.git
cd Apple-Intelligence-Chat
open "Apple Intelligence Chat.xcodeproj"
```

Select a development team, then build and run on an iOS device.

## License

This project is available under the [MIT License](LICENSE).

