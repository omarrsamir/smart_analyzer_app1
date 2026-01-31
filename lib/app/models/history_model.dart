// lib/app/models/history_model.dart
class HistoryModel {
  final int? id;
  final String type;
  final String result;
  final DateTime date;

  HistoryModel({
    this.id,
    required this.type,
    required this.result,
    required this.date,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'type': type,
      'result': result,
      'date': date.toIso8601String(),
    };
  }

  factory HistoryModel.fromMap(Map<String, dynamic> map) {
    return HistoryModel(
      id: map['id'],
      type: map['type'],
      result: map['result'],
      date: DateTime.parse(map['date']),
    );
  }
}
