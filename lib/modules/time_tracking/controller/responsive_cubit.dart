import 'package:flutter_bloc/flutter_bloc.dart';

class ResponsiveState {
  final int crossAxisCount;
  const ResponsiveState({required this.crossAxisCount});
}

class ResponsiveCubit extends Cubit<ResponsiveState> {
  ResponsiveCubit() : super(const ResponsiveState(crossAxisCount: 1));

  /// Calculates and updates grid column count based on screen width.
  void updateGridLayout(double width) {
    int count = 1;

    if (width > 1200) {
      count = 3; // Desktop
    } else if (width > 800) {
      count = 2; // Tablet
    } else {
      count = 1; // Mobile
    }

    // Only emit if changed (to avoid unnecessary rebuilds)
    if (count != state.crossAxisCount) {
      emit(ResponsiveState(crossAxisCount: count));
    }
  }
}