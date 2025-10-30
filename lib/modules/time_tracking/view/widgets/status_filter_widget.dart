import 'package:flutter/material.dart';
import 'package:time_tracking/utlis/colors.dart';

class StatusFilterWidget extends StatelessWidget {
  const StatusFilterWidget({
    super.key,
    required this.count,
    required this.label,
    required this.wordColor,
    required this.isSelected,
  });

  final int count;
  final String label;
  final bool isSelected;
  final Color wordColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.GREY : AppColors.WHITE,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            count.toString(),
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: isSelected ? AppColors.BLACK : AppColors.DARK_GREY,
            ),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: wordColor,
          ),
        ),
      ],
    );
  }
}
