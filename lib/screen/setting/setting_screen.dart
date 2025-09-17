import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:restaurant_app/utils/notification_state.dart';
import 'package:restaurant_app/widgets/card_list_tile_widget.dart';

import '../../data/model/setting.dart';
import '../../main.dart';
import '../../provider/local_notification_provider.dart';
import '../../provider/shared_preferences_provider.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  final themeModeController = TextEditingController();
  late final LocalNotificationProvider _localNotificationProvider;
  late final SharedPreferencesProvider _prefs;

  @override
  void initState() {
    super.initState();

    _localNotificationProvider = context.read<LocalNotificationProvider>();
    _prefs = context.read<SharedPreferencesProvider>();
    _localNotificationProvider.requestPermissions();

    Future.microtask(() async {
      _prefs.getSettingValue();
      final setting = _prefs.setting;

      if (setting != null) {
        _localNotificationProvider.notificationState =
            setting.notificationEnable.isEnable;
      }
    });
  }

  @override
  void dispose() {
    themeModeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final prefs = context.watch<SharedPreferencesProvider>();
    final current = prefs.setting ?? Setting.defaults();
    final bool isDark = current.themeMode;
    final bool lunchEnabled = current.notificationEnable;

    return Scaffold(
      appBar: AppBar(title: const Text('Setting'), centerTitle: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              CardListTileWidget(
                leading: Icons.dark_mode,
                title: 'Dark Mode',
                subtitle: 'Aktifkan tema gelap aplikasi',
                trailing: Switch.adaptive(
                  value: isDark,
                  onChanged: (value) async {
                    final merged = current.copyWith(themeMode: value);
                    await prefs.saveSettingValue(merged);
                    MyApp.themeMode.value = value
                        ? ThemeMode.dark
                        : ThemeMode.light;
                  },
                ),
                onTap: () async {
                  final newValue = !isDark;
                  final merged = current.copyWith(themeMode: newValue);
                  await prefs.saveSettingValue(merged);
                  MyApp.themeMode.value = newValue
                      ? ThemeMode.dark
                      : ThemeMode.light;
                },
              ),
              CardListTileWidget(
                leading: Icons.fastfood,
                title: 'Makan Siang',
                subtitle: 'Aktifkan pengingat makan siang pada pukul 11.00',
                trailing: Switch.adaptive(
                  value: lunchEnabled,
                  onChanged: (value) async {
                    if (value) {
                      await _localNotificationProvider
                          .scheduleDailyNotification();
                    } else {
                      await _localNotificationProvider.cancelLunchReminder();
                    }
                    final merged = current.copyWith(notificationEnable: value);
                    await prefs.saveSettingValue(merged);
                  },
                ),
                onTap: () async {
                  final newValue = !lunchEnabled;
                  if (newValue) {
                    await _localNotificationProvider
                        .scheduleDailyNotification();
                  } else {
                    await _localNotificationProvider.cancelLunchReminder();
                  }
                  final merged = current.copyWith(notificationEnable: newValue);
                  await prefs.saveSettingValue(merged);
                },
              ),
              Card(
                clipBehavior: Clip.antiAlias,
                child: Consumer<LocalNotificationProvider>(
                  builder: (context, value, child) {
                    return ListTile(
                      leading: Icon(Icons.thumb_up),
                      title: Text('Rekomendasi'),
                      subtitle: Text(
                        'Berikan rekomendasi restoran untuk makan siang',
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () async {
                        await _localNotificationProvider.showNotification();
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
