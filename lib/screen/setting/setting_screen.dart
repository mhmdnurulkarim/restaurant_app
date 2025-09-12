import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/model/setting.dart';
import '../../main.dart';
import '../../provider/shared_preferences_provider.dart';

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
      final setting = sharedPreferencesProvider.setting;

      if (setting != null) {
        MyApp.themeMode.value = setting.themeMode
            ? ThemeMode.dark
            : ThemeMode.light;
        // signatureController.text = setting.signature;
        // notificationStateProvider.notificationState =
        //     setting.notificationEnable.isEnable;
      }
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
    final sharedPreferencesProvider = context.watch<SharedPreferencesProvider>();
    final bool isDark = sharedPreferencesProvider.setting?.themeMode ?? false;

    return Scaffold(
      appBar: AppBar(title: const Text('Setting'), centerTitle: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // const NotificationField(),
              SwitchListTile(
                title: const Text('Dark Mode'),
                subtitle: const Text('Aktifkan tema gelap aplikasi'),
                value: isDark,
                onChanged: (value) async {
                  await sharedPreferencesProvider.saveSettingValue(
                    Setting(themeMode: value),
                  );

                  MyApp.themeMode.value = value
                      ? ThemeMode.dark
                      : ThemeMode.light;

                  if (!mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(sharedPreferencesProvider.message)),
                  );
                },
                secondary: const Icon(Icons.dark_mode),
                contentPadding: EdgeInsets.zero,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
