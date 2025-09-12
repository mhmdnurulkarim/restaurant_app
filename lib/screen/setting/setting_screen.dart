import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/model/setting.dart';
import '../../main.dart';
import '../../provider/shared_preferences_provider.dart';
import '../../utils/navigation_route.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  final themeModeController = TextEditingController();

  @override
  void initState() {
    super.initState();

    // final notificationStateProvider = context.read<NotificationStateProvider>();
    final sharedPreferencesProvider = context.read<SharedPreferencesProvider>();
    Future.microtask(() async {
      sharedPreferencesProvider.getSettingValue();
      // signatureController.text = setting.signature;
      // notificationStateProvider.notificationState =
      //     setting.notificationEnable.isEnable;
    });
  }

  // void saveAction() async {
  //   final notificationState = context
  //       .read<NotificationStateProvider>()
  //       .notificationState;
  //   final isNotificationEnable = notificationState.isEnable;
  //   final maximumPageSize =
  //       int.tryParse(maximumPageSizeController.text) ?? defaultPageSizeNumbers;
  //   final signature = signatureController.text;
  //   final Setting setting = Setting(
  //     notificationEnable: isNotificationEnable,
  //     pageNumber: maximumPageSize,
  //     signature: signature,
  //   );
  //
  //   final scaffoldMessenger = ScaffoldMessenger.of(context);
  //   final sharedPreferencesProvider = context.read<SharedPreferencesProvider>();
  //   await sharedPreferencesProvider.saveSettingValue(setting);
  //
  //   scaffoldMessenger.showSnackBar(
  //     SnackBar(content: Text(sharedPreferencesProvider.message)),
  //   );
  // }

  @override
  void dispose() {
    themeModeController.dispose();
    // signatureController.dispose();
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
              Card(
                clipBehavior: Clip.antiAlias,
                child: Builder(
                  builder: (context) {
                    return ListTile(
                      leading: const Icon(Icons.dark_mode_outlined),
                      title: const Text('Dark Mode'),
                      subtitle: const Text('Aktifkan tema gelap aplikasi'),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      trailing: Switch.adaptive(
                        value: isDark,
                        onChanged: (value) async {
                          await prefs.saveSettingValue(
                            Setting(themeMode: value),
                          );

                          MyApp.themeMode.value = value
                              ? ThemeMode.dark
                              : ThemeMode.light;
                        },
                      ),
                      onTap: () async {
                        final newValue = !isDark;
                        await prefs.saveSettingValue(
                          Setting(themeMode: newValue),
                        );

                        MyApp.themeMode.value = newValue
                            ? ThemeMode.dark
                            : ThemeMode.light;
                      },
                    );
                  },
                ),
              ),
              Card(
                clipBehavior: Clip.antiAlias,
                child: ListTile(
                  leading: const Icon(Icons.notifications_outlined),
                  title: const Text('Notifikasi'),
                  subtitle: const Text('Atur preferensi notifikasi'),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      NavigationRoute.notifRoute.name,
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
