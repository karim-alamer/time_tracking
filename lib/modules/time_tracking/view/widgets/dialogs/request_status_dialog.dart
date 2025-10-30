import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:time_tracking/utlis/colors.dart';

class RequestStatusDialog extends StatelessWidget {
  const RequestStatusDialog({
    super.key,
    required this.onNoPressed,
    required this.onYesPressed,
    required this.imageName,
    required this.title,
    required this.content,
    required this.iconBackgroundColor,
  });

  final void Function() onNoPressed;
  final void Function() onYesPressed;
  final String imageName;
  final String title;
  final String content;
  final Color iconBackgroundColor;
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
                color: iconBackgroundColor,
                shape: BoxShape.circle,
              ),
              child: SvgPicture.asset("assets/icons/$imageName.svg"),
            ),
            const SizedBox(height: 30),

            // Title
            Text(
              title,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 15),

            // Subtitle
            Text(
              content,
              textAlign: TextAlign.center,
              style: Theme.of(
                context,
              ).textTheme.bodyLarge?.copyWith(color: AppColors.DARK_GREY),
            ),
            const SizedBox(height: 35),

            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: onNoPressed,
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      backgroundColor: AppColors.GAINSBORO_GREY,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      'No',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: TextButton(
                    onPressed: onYesPressed,
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        vertical: 15,
                        horizontal: 10,
                      ),
                      backgroundColor: AppColors.GREY,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      'Yes',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
