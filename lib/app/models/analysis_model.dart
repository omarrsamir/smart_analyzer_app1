class AnalysisModel {
  final int? id;
  final String type;
  final String input;
  final String result;
  final String date;

  AnalysisModel({
    this.id,
    required this.type,
    required this.input,
    required this.result,
    required this.date,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'type': type,
      'input': input,
      'result': result,
      'date': date,
    };
  }
}
