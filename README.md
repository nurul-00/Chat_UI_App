# Chat UI App

A Flutter-based chat interface created as an educational project. The app demonstrates a conversational UI, asynchronous API communication, conversation context, and user-friendly request states.

## Features

- Chat-style message bubbles for user and assistant messages
- Message composer with a send action
- Loading/typing indicator while a response is being generated
- Sends conversation history as context to an OpenAI-compatible chat-completions API
- Handles common network and API errors without crashing the interface

## Technology

- Flutter and Dart
- Provider (state management, if enabled in the current implementation)
- HTTP networking
- OpenAI-compatible Chat Completions API

## Project Structure

The main application code is located in `lib/`. The current implementation separates message data, API communication, screen logic, reusable chat widgets, and theme configuration.

## Requirements

- Flutter SDK compatible with the version constraints in `pubspec.yaml`
- Dart SDK bundled with Flutter
- Android Studio or Visual Studio Code with Flutter and Dart extensions
- An Android emulator, iOS simulator (macOS required), or a connected device

## Setup

1. Clone the repository:
   ```bash
   git clone https://github.com/nurul-00/Chat_UI_App.git
   cd Chat_UI_App
   ```
2. Install dependencies:
   ```bash
   flutter pub get
   ```
3. Configure the API endpoint and credentials using a local, untracked configuration mechanism appropriate to your environment. Never commit API keys, access tokens, or passwords.
4. Run the app:
   ```bash
   flutter run
   ```

## Security

**Do not store API keys or private credentials in Dart source files, README files, screenshots, or Git history.** If a credential was ever committed or published, revoke it at the provider dashboard immediately and create a replacement. For production use, route requests through a secure backend rather than embedding provider secrets in a mobile application.

## Testing

Run the available Flutter tests with:

```bash
flutter test
```

## Project Status

This repository is an educational Flutter project. Verify the current source code and platform configuration before using it in a production environment.

## License

No license is currently specified. Unless a license is added, all rights remain with the repository owner.
