import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:time_tracking/modules/time_tracking/view/widgets/approve_button.dart';
import 'package:time_tracking/modules/time_tracking/view/widgets/info_widget.dart';
import 'package:time_tracking/modules/time_tracking/view/widgets/reject_button.dart';

class RequestCard extends StatelessWidget {
  const RequestCard({
    super.key,
    required this.type,
    required this.name,
    required this.jobTitle,
    required this.department,
    this.timeframe,
    required this.requestDate,
    this.totalTime,
    this.checkIn,
    this.checkOut,
    this.state,
    this.onApprovePressed,
    this.onRejectPressed,
  });
  final String type;
  final String name;
  final String jobTitle;
  final String department;
  final String? timeframe;
  final String requestDate;
  final String? totalTime;
  final String? checkIn;
  final String? checkOut;
  final String? state;
  final void Function()? onApprovePressed;
  final void Function()? onRejectPressed;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).shadowColor.withValues(alpha: 0.05),
            blurRadius: 4,
            offset: const Offset(2, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceVariant,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: SvgPicture.asset("assets/icons/note.svg"),
              ),
              const SizedBox(width: 8),
              Text(
                "Request Type: ",
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              Text(type, style: Theme.of(context).textTheme.titleMedium),
            ],
          ),
          const SizedBox(height: 12),
          // Requested by
          Row(
            children: [
              SvgPicture.asset("assets/icons/user.svg", width: 20, height: 20),
              const SizedBox(width: 8),
              Text(
                'Requested by:',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(width: 8),
              const CircleAvatar(
                radius: 20,
                backgroundImage: AssetImage('assets/images/person.png'),
              ),
              const SizedBox(width: 8),
              Text(name, style: Theme.of(context).textTheme.titleMedium),
            ],
          ),
          const SizedBox(height: 8),
          InfoWidget(title: "Job Title:", iconName: 'job', info: jobTitle),
          InfoWidget(
            title: "Department:",
            iconName: 'department',
            info: department,
          ),
          InfoWidget(
            title: "Request Date:",
            iconName: 'calendar',
            info: requestDate,
          ),
          if (timeframe != null)
            InfoWidget(
              title: "Requested Timeframe:",
              iconName: 'timeframe',
              info: timeframe!,
            ),
          if (totalTime != null)
            InfoWidget(
              title: "Total Time:",
              iconName: 'time',
              info: totalTime!,
            ),
          if (checkIn != null)
            InfoWidget(
              title: "Check In:",
              iconName: 'check_in',
              info: checkIn!,
            ),
          if (checkOut != null)
            InfoWidget(
              title: "Check Out:",
              iconName: 'check_out',
              info: checkOut!,
            ),
          const Spacer(),
          if (state == null)
            Row(
              children: [
                Expanded(
                  child: RejectButton(
                    title: 'Reject',
                    onPressed: onRejectPressed!,
                  ),
                ),
                SizedBox(width: 16),
                Expanded(child: ApproveButton(onPressed: onApprovePressed!)),
              ],
            ),
          if (state == 'Approved')
            Center(
              child: SizedBox(
                width: double.infinity,
                child: IgnorePointer(child: ApproveButton(onPressed: () {})),
              ),
            ),
          if (state == 'Rejected')
            Center(
              child: SizedBox(
                width: double.infinity,
                child: IgnorePointer(
                  child: RejectButton(title: 'Rejected', onPressed: () {}),
                ),
              ),
            ),
          if (state == 'Canceled')
            Center(
              child: SizedBox(
                width: double.infinity,
                child: IgnorePointer(
                  child: RejectButton(title: 'Canceled', onPressed: () {}),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
