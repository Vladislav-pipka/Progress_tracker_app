
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/quote.dart';
import '../services/motivation_service.dart';

part 'motivation_provider.g.dart';

@riverpod
MotivationService motivationService(MotivationServiceRef ref) {
  return MotivationService();
}

@riverpod
Future<Quote> motivationalQuote(MotivationalQuoteRef ref) {
  return ref.watch(motivationServiceProvider).getMotivationalQuote();
}
