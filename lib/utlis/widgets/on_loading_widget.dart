import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:time_tracking/utlis/colors.dart';

class OnLoadingWidget extends StatelessWidget {
  const OnLoadingWidget({super.key, this.topPadding});
  final double? topPadding;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsetsDirectional.only(
        top: topPadding ?? MediaQuery.of(context).size.height * 0.2,
      ),
      width: double.infinity,
      child: SpinKitCubeGrid(color: AppColors.DARK_PRIMARY, size: 45.0),
    );
  }
}
