import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:time_tracking/modules/time_tracking/controller/responsive_cubit.dart';
import 'package:time_tracking/modules/time_tracking/controller/time_tracking_cubit/time_tracking_cubit.dart';
import 'package:time_tracking/modules/time_tracking/controller/time_tracking_cubit/time_tracking_cubit_state.dart';
import 'package:time_tracking/modules/time_tracking/view/widgets/profile_header.dart';
import 'package:time_tracking/modules/time_tracking/view/widgets/request_card.dart';
import 'package:time_tracking/modules/time_tracking/view/widgets/status_filter_widget.dart';
import 'package:time_tracking/utlis/colors.dart';
import 'package:time_tracking/utlis/widgets/on_loading_widget.dart';

class TrackingBody extends StatelessWidget {
  const TrackingBody({super.key});

  @override
  Widget build(BuildContext context) {
    BlocProvider.of<ResponsiveCubit>(
      context,
    ).updateGridLayout(MediaQuery.of(context).size.width);

    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hide button
            Align(
              alignment: AlignmentDirectional.topEnd,
              child: TextButton(
                onPressed: () => {},
                child: Text(
                  "Hide",
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    decoration: TextDecoration.underline,
                    color: AppColors.BLUE,
                  ),
                ),
              ),
            ),
            // Profile header
            const ProfileHeader(),
            const SizedBox(height: 20),
            // Status Filters
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    StatusFilterWidget(
                      count: 14,
                      label: "All",
                      isSelected: true,
                      wordColor: AppColors.BLACK,
                    ),
                    const SizedBox(width: 16),
                    StatusFilterWidget(
                      count: 5,
                      label: "Approved",
                      wordColor: AppColors.GREEN,
                      isSelected: false,
                    ),
                    const SizedBox(width: 16),
                    StatusFilterWidget(
                      count: 7,
                      label: "Pending",
                      wordColor: AppColors.ORANGE,
                      isSelected: false,
                    ),
                    const SizedBox(width: 16),
                    StatusFilterWidget(
                      count: 2,
                      label: "Rejected",
                      wordColor: AppColors.RED,
                      isSelected: false,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Search bar
            Row(
              children: [
                Expanded(
                  flex: 4,
                  child: TextFormField(
                    onChanged: (value) async => await context
                        .read<TimeTrackingCubit>()
                        .fetchRequests(type: value),
                    decoration: InputDecoration(
                      hintText: "Search",
                      prefixIcon: Padding(
                        padding: const EdgeInsets.all(12),
                        child: SvgPicture.asset(
                          "assets/icons/search.svg",
                          width: 16,
                          height: 16,
                        ),
                      ),
                      filled: true,
                      fillColor: Theme.of(context).cardColor,
                      contentPadding: const EdgeInsets.symmetric(vertical: 12),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                // Filter button
                const SizedBox(width: 10),
                Flexible(
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).cardColor,
                      foregroundColor: Theme.of(context).colorScheme.onSurface,
                      fixedSize: const Size(50, 50),
                      elevation: 4,
                      shadowColor: Theme.of(
                        context,
                      ).shadowColor.withOpacity(0.1),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: EdgeInsets.zero,
                    ),
                    child: SvgPicture.asset("assets/icons/filter.svg"),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            BlocBuilder<ResponsiveCubit, ResponsiveState>(
              builder: (context, state) {
                return BlocConsumer<TimeTrackingCubit, TimeTrackingCubitState>(
                  listener: (context, timeTrackingState) {
                    timeTrackingState.maybeWhen(
                      loaded: (requests, requestApproved) async {
                        if (requestApproved == true) {
                          await BlocProvider.of<TimeTrackingCubit>(
                            context,
                          ).showSuccessDialog(context);
                        }
                      },
                      orElse: () {},
                    );
                  },
                  builder: (context, timeTrackingState) {
                    return timeTrackingState.map(
                      init: (_) => const SizedBox.shrink(),
                      error: (value) =>
                          Center(child: Text('Error: ${value.message}')),
                      loading: (_) => const OnLoadingWidget(),
                      loaded: (value) => GridView.builder(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: state.crossAxisCount,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                          childAspectRatio: 1.09,
                        ),
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: value.requests.length,
                        itemBuilder: (context, index) {
                          return RequestCard(
                            type: value.requests[index].type,
                            name: value.requests[index].name,
                            jobTitle: value.requests[index].jobTitle,
                            department: value.requests[index].department,
                            timeframe: value.requests[index].timeframe,
                            requestDate: value.requests[index].requestDate,
                            totalTime: value.requests[index].totalTime,
                            checkIn: value.requests[index].checkIn,
                            checkOut: value.requests[index].checkOut,
                            state: value.requests[index].state,
                            onApprovePressed: () async {
                              final confirm = await context
                                  .read<TimeTrackingCubit>()
                                  .showApprovalDialog(
                                    context,
                                    isRejected: false,
                                  );
                              if (confirm == true) {
                                await context
                                    .read<TimeTrackingCubit>()
                                    .updateRequest(
                                      requestId: value.requests[index].id,
                                      isAccepted: true,
                                    );
                              }
                            },
                            onRejectPressed: () async {
                              await context
                                  .read<TimeTrackingCubit>()
                                  .showApprovalDialog(
                                    context,
                                    isRejected: true,
                                    requestId: value.requests[index].id,
                                  );
                            },
                          );
                        },
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
