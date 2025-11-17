import 'package:progress_tracker_app/models/quote.dart';

class MotivationService {
  // No longer uses Dio or fetches from the internet.
  Future<Quote> getMotivationalQuote() async {
    // This method now just returns a fixed, hardcoded quote.
    // The actual text will be handled by the localization provider in the UI.
    return const Quote(
      content: 'The journey of a thousand miles begins with a single step.',
      author: 'Lao Tzu',
    );
  }
}