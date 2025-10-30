import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:time_tracking/utlis/colors.dart';

class InfoWidget extends StatelessWidget {
  const InfoWidget({
    super.key,
    required this.iconName,
    required this.title,
    required this.info,
  });

  final String iconName;
  final String title;
  final String info;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SvgPicture.asset("assets/icons/$iconName.svg", width: 20, height: 20),
        const SizedBox(width: 8),
        Text(
          title,
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(color: AppColors.DIM_GREY),
        ),
        const SizedBox(width: 2),
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            child: Text(
              info,
              style: Theme.of(context).textTheme.titleMedium,
              softWrap: false,
              overflow: TextOverflow.visible,
            ),
          ),
        ),
      ],
    );
  }
}
