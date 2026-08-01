# Chat UI App (Flutter)

A modern, minimal AI chatbot UI built with Flutter, integrated with a custom
OpenAI-compatible LLM API.

## Features
- Clean chat UI: user messages on the right, AI responses on the left
- Message input field with send button
- Animated typing/loading indicator while waiting for a reply
- HTTP integration with an OpenAI-compatible `/v1/chat/completions` endpoint
- Sends prior conversation turns as context
- Friendly error handling for no internet, timeouts, and API failures

## Project Structure
```
lib/
  models/
    message.dart          # Message model: role, text, timestamp, status
  services/
    chat_api_service.dart # Handles HTTP requests to the LLM API
  screens/
    chat_screen.dart      # Main chat screen (state, scroll, send logic)
  widgets/
    chat_bubble.dart       # User/assistant message bubble
    chat_input.dart         # Bottom input bar + send button
    typing_indicator.dart   # Animated "typing..." bubble
  theme/
    app_theme.dart          # Colors, gradients, text styles
  main.dart                # App entry point
```

## API Configuration
The app is pre-configured with the credentials provided for this assignment,
in `lib/services/chat_api_service.dart`:

```dart
static const String baseUrl = 'https://api.durjoyai.com';
static const String model = 'durjoy-kotha-1';
static const String apiKey = 'sk-LvqSBOf0jxFCYNvf6vPpQ';
```

If your instructor gives you different credentials, just update those three
constants — nothing else needs to change.

> Note: For a real production app, never hardcode API keys in client source
> code. Keep this in mind if you extend the project beyond this assignment.

## How to Run (Android Studio)

1. Unzip this project and open the folder in **Android Studio** (`File > Open`).
2. Make sure the **Flutter** and **Dart** plugins are installed
   (`File > Settings > Plugins`).
3. Let Android Studio index the project, then open a terminal (or use the
   built-in terminal) and run:
   ```
   flutter pub get
   ```
4. Select an Android emulator or a connected physical device from the device
   dropdown.
5. Click **Run** (▶) or run:
   ```
   flutter run
   ```

## Requirements
- Flutter SDK 3.24+ (Dart 3.3+)
- Android SDK / Android Studio Giraffe or newer
- An emulator or device running Android 5.0 (API 21) or higher

## How It Works
1. The user types a message and taps send.
2. The message is added to the chat list and shown immediately on the right.
3. A typing indicator appears on the left while the app calls the API.
4. `ChatApiService` sends a POST request to
   `https://api.durjoyai.com/v1/chat/completions` with the model name and the
   full message history (so the AI has context).
5. The assistant's reply is parsed from the JSON response and added as a new
   bubble on the left.
6. If there's no internet connection, the request times out, or the API
   returns an error, a friendly error bubble/snackbar is shown instead of
   crashing the app.
