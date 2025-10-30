import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:time_tracking/utlis/colors.dart';

class ApproveButton extends StatelessWidget {
  const ApproveButton({super.key, required this.onPressed});
  final void Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.GREEN,
          shape: BoxShape.circle,
        ),
        child: SvgPicture.asset("assets/icons/check.svg"),
      ),
      label: Text(
        'Approve',
        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
          color: AppColors.GREEN,
          fontWeight: FontWeight.w600,
        ),
      ),
      style: OutlinedButton.styleFrom(
        side: BorderSide(color: AppColors.GREEN, width: 1),
        padding: EdgeInsets.symmetric(vertical: 10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
