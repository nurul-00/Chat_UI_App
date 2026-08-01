import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../models/message.dart';

/// Thrown by [ChatApiService] whenever a request fails, with a
/// human-readable [message] safe to show directly in the UI.
class ChatApiException implements Exception {
  final String message;
  ChatApiException(this.message);

  @override
  String toString() => message;
}

/// Handles all HTTP communication with the LLM backend.
///
/// The backend is expected to expose an OpenAI-compatible
/// `/v1/chat/completions` endpoint.
class ChatApiService {
  // ---------------------------------------------------------------------
  // API credentials / configuration
  // ---------------------------------------------------------------------
  static const String baseUrl = 'https://api.durjoyai.com';
  static const String model = 'durjoy-kotha-1';
  static const String apiKey = 'sk-LvqSBOf0jxFCYNvf6vPpQ';

  static const Duration _timeout = Duration(seconds: 30);

  /// Optional system prompt sent as the first message to steer the
  /// assistant's behaviour/persona. Feel free to customize.
  static const String systemPrompt =
      'You are a helpful, friendly assistant inside a mobile chat app. '
      'Keep answers clear and concise.';

  /// Sends the full conversation ([history]) to the chat completion
  /// endpoint and returns the assistant's reply text.
  ///
  /// Throws a [ChatApiException] with a friendly message on any failure
  /// (no internet, timeout, bad status code, unexpected response shape).
  Future<String> sendMessage(List<Message> history) async {
    final uri = Uri.parse('$baseUrl/v1/chat/completions');

    final messages = <Map<String, String>>[
      {'role': 'system', 'content': systemPrompt},
      ...history.map((m) => m.toApiJson()),
    ];

    final body = jsonEncode({
      'model': model,
      'messages': messages,
      'temperature': 0.7,
    });

    http.Response response;
    try {
      response = await http
          .post(
            uri,
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Bearer $apiKey',
            },
            body: body,
          )
          .timeout(_timeout);
    } on SocketException {
      throw ChatApiException(
        'No internet connection. Please check your network and try again.',
      );
    } on HttpException {
      throw ChatApiException('Could not reach the server. Please try again.');
    } on FormatException {
      throw ChatApiException('Received an invalid response from the server.');
    } catch (e) {
      if (e.toString().contains('TimeoutException')) {
        throw ChatApiException('The request timed out. Please try again.');
      }
      throw ChatApiException('Something went wrong: ${e.toString()}');
    }

    if (response.statusCode == 401 || response.statusCode == 403) {
      throw ChatApiException('Authentication failed. Please check the API key.');
    }
    if (response.statusCode == 429) {
      throw ChatApiException('Too many requests. Please wait a moment and try again.');
    }
    if (response.statusCode >= 500) {
      throw ChatApiException('The server is having issues. Please try again later.');
    }
    if (response.statusCode != 200) {
      throw ChatApiException(
        'Request failed (status ${response.statusCode}). Please try again.',
      );
    }

    try {
      final decoded = jsonDecode(utf8.decode(response.bodyBytes));
      final choices = decoded['choices'] as List<dynamic>?;
      if (choices == null || choices.isEmpty) {
        throw const FormatException('No choices in response');
      }
      final content = choices.first['message']?['content'];
      if (content == null || content.toString().trim().isEmpty) {
        throw const FormatException('Empty content in response');
      }
      return content.toString().trim();
    } catch (e) {
      throw ChatApiException(
        'Could not understand the server response. Please try again.',
      );
    }
  }
}
