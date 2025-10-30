import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:time_tracking/utlis/colors.dart';

class RejectButton extends StatelessWidget {
  const RejectButton({super.key, required this.onPressed, required this.title});
  final void Function() onPressed;
  final String title;
  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(color: AppColors.RED, shape: BoxShape.circle),
        child: SvgPicture.asset("assets/icons/stop.svg"),
      ),
      label: Text(
        title,
        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
          color: AppColors.RED,
          fontWeight: FontWeight.w600,
        ),
      ),
      style: OutlinedButton.styleFrom(
        side: BorderSide(color: AppColors.RED, width: 1),
        padding: EdgeInsets.symmetric(vertical: 10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
