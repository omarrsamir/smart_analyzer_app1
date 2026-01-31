import 'package:get/get.dart';
import '../models/history_model.dart';
import '../services/database_service.dart';

class HistoryController extends GetxController {
  final historyList = <HistoryModel>[].obs;
  final DatabaseService _db = DatabaseService();

  @override
  void onInit() {
    loadHistory();
    super.onInit();
  }

  Future<void> loadHistory() async {
    final data = await _db.getHistory();
    historyList.value =
        data.map((e) => HistoryModel.fromMap(e)).toList();
  }

  Future<void> addHistory(HistoryModel model) async {
    await _db.insertHistory(model.toMap());
    loadHistory();
  }

  Future<void> clearHistory() async {
    await _db.clearHistory();
    loadHistory();
  }
}
