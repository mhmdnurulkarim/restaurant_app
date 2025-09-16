class Setting {
  final bool themeMode;
  final bool notificationEnable;

  Setting({
    required this.themeMode,
    required this.notificationEnable,
  });

  Setting copyWith({
    bool? themeMode,
    bool? notificationEnable,
  }) {
    return Setting(
      themeMode: themeMode ?? this.themeMode,
      notificationEnable: notificationEnable ?? this.notificationEnable,
    );
  }
}