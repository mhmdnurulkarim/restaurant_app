class Setting {
  final bool themeMode;
  final bool notificationEnable;

  Setting({
    required this.themeMode,
    required this.notificationEnable,
  });

  factory Setting.defaults() => Setting(themeMode: false, notificationEnable: false);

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