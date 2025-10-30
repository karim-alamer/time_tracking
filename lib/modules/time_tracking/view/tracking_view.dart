import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:time_tracking/modules/time_tracking/controller/responsive_cubit.dart';
import 'package:time_tracking/modules/time_tracking/controller/time_tracking_cubit/time_tracking_cubit.dart';
import 'package:time_tracking/modules/time_tracking/view/widgets/tracking_body.dart';

class TrackingView extends StatelessWidget {
  const TrackingView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<TimeTrackingCubit>(
          create: (_) => TimeTrackingCubit()..fetchRequests(),
        ),
        BlocProvider<ResponsiveCubit>(
          create: (_) => ResponsiveCubit(),
        ),
      ],
      child: Scaffold(
        appBar: AppBar(
          toolbarHeight: 100,
          title: const Text('Tracking Time'),
        ),
        body: const TrackingBody(),
      ),
    );
  }
}
