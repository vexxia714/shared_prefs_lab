class SettingsModel {
  // Theme
  final String themeMode;
  final bool useSystemTheme;

  // Language
  final String language;

  // Notifications
  final bool notificationsEnabled;
  final List<String> notificationTypes;

  // Profile
  final String userName;
  final String userBio;
  final int userAge;
  final bool isProfileComplete;

  // UI Preferences
  final double fontSizeMultiplier;
  final double volumeLevel;
  final bool animationsEnabled;

  // Lists
  final List<String> favoriteMovies;
  final List<String> favoriteSongs;

  // App Data
  final int appLaunchCount;
  final DateTime firstInstallDate;
  final List<String> recentSearches;

  SettingsModel({
    this.themeMode = 'system',
    this.useSystemTheme = true,
    this.language = 'th',
    this.notificationsEnabled = true,
    this.notificationTypes = const ['email', 'push', 'sms'],
    this.userName = 'ผู้ใช้',
    this.userBio = '',
    this.userAge = 25,
    this.isProfileComplete = false,
    this.fontSizeMultiplier = 1.0,
    this.volumeLevel = 0.7,
    this.animationsEnabled = true,
    this.favoriteMovies = const [],
    this.favoriteSongs = const [],
    this.appLaunchCount = 0,
    required this.firstInstallDate,
    this.recentSearches = const [],
  });

  Map<String, dynamic> toJson() => {
        'themeMode': themeMode,
        'useSystemTheme': useSystemTheme,
        'language': language,
        'notificationsEnabled': notificationsEnabled,
        'notificationTypes': notificationTypes,
        'userName': userName,
        'userBio': userBio,
        'userAge': userAge,
        'isProfileComplete': isProfileComplete,
        'fontSizeMultiplier': fontSizeMultiplier,
        'volumeLevel': volumeLevel,
        'animationsEnabled': animationsEnabled,
        'favoriteMovies': favoriteMovies,
        'favoriteSongs': favoriteSongs,
        'appLaunchCount': appLaunchCount,
        'firstInstallDate': firstInstallDate.toIso8601String(),
        'recentSearches': recentSearches,
      };

  factory SettingsModel.fromJson(Map<String, dynamic> json) {
    return SettingsModel(
      themeMode: json['themeMode'] ?? 'system',
      useSystemTheme: json['useSystemTheme'] ?? true,
      language: json['language'] ?? 'th',
      notificationsEnabled: json['notificationsEnabled'] ?? true,
      notificationTypes: List<String>.from(json['notificationTypes'] ?? []),
      userName: json['userName'] ?? 'ผู้ใช้',
      userBio: json['userBio'] ?? '',
      userAge: json['userAge'] ?? 25,
      isProfileComplete: json['isProfileComplete'] ?? false,
      fontSizeMultiplier: (json['fontSizeMultiplier'] ?? 1.0).toDouble(),
      volumeLevel: (json['volumeLevel'] ?? 0.7).toDouble(),
      animationsEnabled: json['animationsEnabled'] ?? true,
      favoriteMovies: List<String>.from(json['favoriteMovies'] ?? []),
      favoriteSongs: List<String>.from(json['favoriteSongs'] ?? []),
      appLaunchCount: json['appLaunchCount'] ?? 0,
      firstInstallDate: DateTime.parse(json['firstInstallDate'] ?? DateTime.now().toIso8601String()),
      recentSearches: List<String>.from(json['recentSearches'] ?? []),
    );
  }
}
