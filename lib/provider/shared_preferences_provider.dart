import 'package:flutter/material.dart';
import 'package:restaurant_app/data/local/shared_preferences_service.dart';

import '../data/model/setting.dart';

class SharedPreferencesProvider extends ChangeNotifier {
  final SharedPreferencesService _service;

  SharedPreferencesProvider(this._service);

  String _message = "";

  String get message => _message;

  Setting? _setting;

  Setting? get setting => _setting;

  Future<void> saveSettingValue(Setting value) async {
    try {
      await _service.saveSettingValue(value);
      _setting = value;
      _message = "Your data is saved";
    } catch (e) {
      _message = "Failed to save your data";
    } finally {
      notifyListeners();
    }
  }

  void getSettingValue() {
    try {
      _setting = _service.getSettingValue();
      _message = "Data successfully retrieved";
    } catch (e) {
      _message = "Failed to get your data";
    } finally {
      notifyListeners();
    }
  }
}
