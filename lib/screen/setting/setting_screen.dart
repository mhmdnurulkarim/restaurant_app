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

    _localNotificationProvider  = context.read<LocalNotificationProvider>();
    _prefs = context.read<SharedPreferencesProvider>();
    _localNotificationProvider.requestPermissions();

    Future.microtask(() async {
      _prefs.getSettingValue();
      final setting = _prefs.setting;

      if (setting == null) {
        _localNotificationProvider.notificationState = setting!.notificationEnable.isEnable;
      }
    });
  }

  Future<void> _showNotification() async {
    _localNotificationProvider.showNotification();
  }

  Future<void> _scheduleDailyNotification() async {
    _localNotificationProvider.scheduleDailyNotification();
  }

  Future<void> _checkPendingNotificationRequests() async {
    await _localNotificationProvider.checkPendingNotificationRequests(context);

    _localNotificationProvider..cancelNotification(item.id)..checkPendingNotificationRequests(context);
  }

  @override
  void dispose() {
    themeModeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final prefs = context.watch<SharedPreferencesProvider>();
    final bool isDark = prefs.setting?.themeMode ?? false;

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
                    await prefs.saveSettingValue(Setting(themeMode: value));

                    MyApp.themeMode.value = value
                        ? ThemeMode.dark
                        : ThemeMode.light;
                  },
                ),
                onTap: () async {
                  final newValue = !isDark;
                  await prefs.saveSettingValue(Setting(themeMode: newValue));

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
                  value: isDark,
                  onChanged: (value) async {
                    await prefs.saveSettingValue(Setting(themeMode: value));

                    MyApp.themeMode.value = value
                        ? ThemeMode.dark
                        : ThemeMode.light;
                  },
                ),
                onTap: () async {
                  final newValue = !isDark;
                  await prefs.saveSettingValue(Setting(themeMode: newValue));

                  MyApp.themeMode.value = newValue
                      ? ThemeMode.dark
                      : ThemeMode.light;
                },
              ),
          Card(
            clipBehavior: Clip.antiAlias,
            child: Consumer<LocalNotificationProvider>(
              builder: (context, value, child) {
                return ListTile(
                  leading: Icon(Icons.thumb_up),
                  title: Text('Rekomendasi'),
                  subtitle: Text('Berikan rekomendasi restoran untuk makan siang'),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () async {
                    await _showNotification();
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
