import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:time_tracking/modules/time_tracking/controller/time_tracking_cubit/time_tracking_cubit.dart';
import 'package:time_tracking/modules/time_tracking/controller/time_tracking_cubit/time_tracking_cubit_state.dart';
import 'package:time_tracking/utlis/colors.dart';

import '../../../../../utlis/colors.dart';

class ReasonOfRejectionDialog extends StatelessWidget {
  const ReasonOfRejectionDialog({super.key, required this.timeTrackingCubit});

  final TimeTrackingCubit timeTrackingCubit;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      backgroundColor: AppColors.WHITE,
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: SizedBox(
          width: 460,
          child: BlocBuilder<TimeTrackingCubit, TimeTrackingCubitState>(
            builder: (context, state) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// Header
                  Row(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.LIGHT_GREY,
                          shape: BoxShape.circle,
                        ),
                        padding: const EdgeInsets.all(8),
                        child: const Icon(
                          Icons.block,
                          color: AppColors.BLACK,
                          size: 22,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Reason Of Rejection',
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  /// Label
                  const Text(
                    'Justifications',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 8),

                  TextField(
                    controller: context
                        .read<TimeTrackingCubit>()
                        .justificationController,
                    maxLength: 500,
                    maxLines: 5,
                    onChanged: (_) {},
                    decoration: InputDecoration(
                      hintText: 'Text here',
                      filled: true,
                      fillColor: AppColors.LIGHT_GREY,
                      counterText:
                          '${context.read<TimeTrackingCubit>().justificationController.text.length}/500',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.all(12),
                    ),
                  ),
                  const SizedBox(height: 16),

                  /// Submit Button
                  Align(
                    alignment: Alignment.centerRight,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            context.read<TimeTrackingCubit>().canSubmit()
                            ? AppColors.DIM_GREY
                            : AppColors.GREY,
                        foregroundColor: AppColors.WHITE,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 36,
                          vertical: 14,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                      ),
                      child: Text(
                        'Submit',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
