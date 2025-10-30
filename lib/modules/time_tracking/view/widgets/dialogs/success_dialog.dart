import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:time_tracking/utlis/colors.dart';

class SuccessDialog extends StatelessWidget {
  const SuccessDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Container(
        padding: const EdgeInsets.all(40),
        decoration: BoxDecoration(
          color: AppColors.WHITE,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 80,
              width: 80,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.GREEN,
                shape: BoxShape.circle,
              ),
              child: SvgPicture.asset("assets/icons/check.svg"),
            ),
            const SizedBox(height: 30),

            // Title
            Text(
              'Service Requested',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 15),

            // Subtitle
            Text(
              'You Successfully Approved This Request',
              textAlign: TextAlign.center,
              style: Theme.of(
                context,
              ).textTheme.bodyLarge?.copyWith(color: AppColors.DARK_GREY),
            ),
          ],
        ),
      ),
    );
  }
}
