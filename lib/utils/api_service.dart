import 'dart:convert';
import 'dart:math';
import 'package:http/http.dart' as http;

class ApiService {
  static final _rand = Random();

  static Future<String> generateCaption({String? userInput, String? imagePath}) async {
    try {
      await Future.delayed(const Duration(seconds: 2));
      final response = await http.get(Uri.parse('https://dummyjson.com/quotes'));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final quotes = List<Map<String, dynamic>>.from(data['quotes']);
        final randomQuote = quotes[_rand.nextInt(quotes.length)]['quote'] as String;
        return "AI Suggests: ${randomQuote.trim()} ✨";
      } else {
        throw Exception('Failed to fetch caption');
      }
    } catch (e) {
      final fallback = [
        "Finding joy in every frame 🌿",
        "Moments that speak louder than words 🎞️",
        "Just a vibe, nothing else 💫",
        "When simplicity meets beauty 🌸",
      ];
      return fallback[_rand.nextInt(fallback.length)];
    }
  }
}
