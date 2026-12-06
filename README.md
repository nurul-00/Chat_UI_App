# Chat UI App — Flutter

<p align="center"><strong>A conversational Flutter interface demonstrating message presentation and asynchronous chat API communication.</strong></p>

## Table of Contents
- [Overview](#overview)
- [Features](#features)
- [Conversation Flow](#conversation-flow)
- [Technology Stack](#technology-stack)
- [Project Organization](#project-organization)
- [Requirements](#requirements)
- [Getting Started](#getting-started)
- [API Configuration](#api-configuration)
- [Run and Test](#run-and-test)
- [Security](#security)
- [Current Scope](#current-scope)
- [Potential Improvements](#potential-improvements)
- [License](#license)

## Overview
**Chat UI App** is an educational Flutter project focused on building a chat-style interface and connecting it to an OpenAI-compatible Chat Completions API.

The application demonstrates message bubbles, a message composer, a loading/typing indicator, conversation context, and handling for common network or API errors. Its purpose is to explore the UI and integration patterns behind a conversational application.

## Features
- Chat-style message bubbles for user and assistant messages.
- Message composer with a send action.
- Loading/typing indicator while a response is being generated.
- Sends conversation history as context to an OpenAI-compatible chat-completions endpoint.
- Handles common network and API errors without intentionally crashing the interface.
- Main application code organized under `lib/`.

## Conversation Flow
A typical interaction follows this sequence:
1. The user enters a message in the composer.
2. The app adds the user message to the conversation UI.
3. The service sends the conversation context to the configured chat API.
4. The UI displays a loading indicator while awaiting the response.
5. The assistant response is added to the conversation.
6. If the request fails, the UI should communicate the error and allow the user to retry.

Review the current source to confirm how messages are stored, whether history persists between launches, and how errors are represented.

## Technology Stack
- Flutter
- Dart
- Material UI
- HTTP networking
- OpenAI-compatible Chat Completions API
- Provider only if it is used by the current state-management implementation

## Project Organization
The current source is located under `lib/` and separates message data, API communication, screen logic, reusable chat widgets, and theme configuration. Refer to the actual directory tree for exact file names.

A maintainable chat architecture generally keeps:
- Message models separate from UI widgets.
- API request/response handling in a service.
- Conversation state in a provider or equivalent state holder.
- Presentation widgets focused on rendering and user interaction.

## Requirements
- Flutter SDK compatible with `pubspec.yaml`.
- Dart SDK bundled with Flutter.
- Android Studio or VS Code with Flutter and Dart extensions.
- Android emulator, iOS simulator (macOS required), or supported physical device.
- Network access to the configured API endpoint.

## Getting Started
Clone the repository:
```bash
git clone https://github.com/nurul-00/Chat_UI_App.git
cd Chat_UI_App
```

Install dependencies:
```bash
flutter pub get
```

## API Configuration
Configure the API endpoint and credentials using the local configuration mechanism supported by the current source.

Never commit API keys, access tokens, passwords, or private endpoint credentials. If a credential was ever committed or published, revoke it at the provider dashboard and create a replacement.

Before running the app, verify:
- The API base URL is correct.
- The selected model is available to the account.
- The request format matches the provider's current API contract.
- Network and timeout errors are handled.
- The API key is not exposed in screenshots, logs, or Git history.

## Run and Test
Run the application:
```bash
flutter run
```

Run static analysis:
```bash
flutter analyze
```

Run tests:
```bash
flutter test
```

## Security
A mobile application is not a secure place for a long-lived provider secret. For production use, route requests through a backend that protects the provider key, validates requests, applies rate limits, and controls allowed models.

Also consider:
- Limiting message length and conversation history.
- Avoiding sensitive user content in logs.
- Providing clear privacy information.
- Handling provider errors without exposing internal server details.
- Adding abuse prevention before making the API publicly accessible.

## Current Scope
This is an educational chat-interface project. Verify the current code for the exact provider configuration, persistence behavior, supported models, and conversation features. Do not assume authentication, cloud history, streaming output, or production-grade moderation unless implemented.

## Potential Improvements
1. Add streaming responses if supported by the backend.
2. Add a retry action for failed requests.
3. Add clear-conversation and conversation persistence controls.
4. Add unit tests for message serialization and API response parsing.
5. Add widget tests for sending and rendering messages.
6. Add accessible labels and responsive layout checks.
7. Move provider secrets behind a secure backend.
8. Document model selection and API usage limits.

## License
No explicit open-source license is currently specified. Unless a license is added, the source remains subject to the repository owner's rights. Contact the owner before reuse or redistribution.
