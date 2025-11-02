import 'package:flutter/material.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:time_tracking/modules/time_tracking/view/tracking_view.dart';
import 'package:time_tracking/utlis/colors.dart';
import 'package:time_tracking/utlis/theme.dart';
import 'package:time_tracking/utlis/widgets/on_loading_widget.dart';

class AppWidget extends StatelessWidget {
  const AppWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GlobalLoaderOverlay(
      overlayWidgetBuilder: (_) {
        return Container(
          color: AppColors.WHITE,
          child: OnLoadingWidget(topPadding: 0),
        );
      },
      child: MaterialApp(
        title: 'Tracking Time',
        theme: MediaQuery.of(context).platformBrightness == Brightness.light
            ? AppTheme.lightTheme
            : AppTheme.darkTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
        home: const TrackingView(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
