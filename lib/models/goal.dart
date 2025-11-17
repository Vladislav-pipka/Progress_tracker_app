import 'package:freezed_annotation/freezed_annotation.dart';

part 'goal.freezed.dart';
part 'goal.g.dart';

@freezed
class Goal with _$Goal {
  const Goal._(); // Private constructor for getters

  const factory Goal({
    int? id,
    required String title,
    String? description,
    @JsonKey(name: 'start_date') required DateTime startDate,
    @JsonKey(name: 'target_date') required DateTime targetDate,
    @JsonKey(name: 'target_value') required int targetValue,
    @JsonKey(name: 'current_value', defaultValue: 0) required int currentValue,
  }) = _Goal;

  factory Goal.fromJson(Map<String, dynamic> json) => _$GoalFromJson(json);

  double get progressPercent {
    if (targetValue == 0) {
      return 0.0;
    }
    return (currentValue / targetValue) * 100;
  }
}