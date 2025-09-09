class SettingsState {
  final bool useOptimizedVersion;
  final bool showPerformanceMetrics;

  const SettingsState({
    required this.useOptimizedVersion,
    required this.showPerformanceMetrics,
  });

  SettingsState copyWith({
    bool? useOptimizedVersion,
    bool? showPerformanceMetrics,
  }) {
    return SettingsState(
      useOptimizedVersion: useOptimizedVersion ?? this.useOptimizedVersion,
      showPerformanceMetrics:
          showPerformanceMetrics ?? this.showPerformanceMetrics,
    );
  }
}
