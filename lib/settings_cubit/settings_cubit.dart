import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:performance_example/settings_cubit/settings_states.dart';

class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit()
    : super(
        const SettingsState(
          useOptimizedVersion: false,
          showPerformanceMetrics: true,
        ),
      );

  void toggleOptimization() {
    emit(state.copyWith(useOptimizedVersion: !state.useOptimizedVersion));
  }

  void toggleMetrics() {
    emit(state.copyWith(showPerformanceMetrics: !state.showPerformanceMetrics));
  }
}
