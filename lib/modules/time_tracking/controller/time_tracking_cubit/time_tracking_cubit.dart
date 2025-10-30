import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:time_tracking/injection.dart';
import 'package:time_tracking/modules/time_tracking/controller/time_tracking_cubit/time_tracking_cubit_state.dart';
import 'package:time_tracking/modules/time_tracking/view/widgets/dialogs/reason_of_rejection.dart';
import 'package:time_tracking/modules/time_tracking/view/widgets/dialogs/request_status_dialog.dart';
import 'package:time_tracking/modules/time_tracking/view/widgets/dialogs/success_dialog.dart';
import 'package:time_tracking/utlis/colored_print.dart';
import 'package:time_tracking/utlis/colors.dart';
import 'package:time_tracking/utlis/domain/repo/iuser_repo.dart';

class TimeTrackingCubit extends Cubit<TimeTrackingCubitState> {
  TimeTrackingCubit() : super(TimeTrackingCubitState.init());
  TextEditingController justificationController = TextEditingController();

  @override
  Future<void> close() {
    justificationController.dispose();
    return super.close();
  }

  Future<void> fetchRequests({String? type, bool? isAccepted}) async {
    try {
      emit(const TimeTrackingCubitState.loading());
      final requests = await getIt<IUserRepo>().fetchUserRequests(type: type);
      requests.fold(
        (failure) =>
            emit(TimeTrackingCubitState.error(message: failure.toString())),
        (requests) => emit(
          TimeTrackingCubitState.loaded(
            requests: requests,
            requestApproved: isAccepted,
          ),
        ),
      );
    } catch (e) {
      emit(TimeTrackingCubitState.error(message: e.toString()));
    }
  }

  Future<void> updateRequest({
    required String requestId,
    required bool isAccepted,
  }) async {
    try {
      emit(const TimeTrackingCubitState.loading());
      await getIt<IUserRepo>()
          .updateRequest(requestId: requestId, isAccepted: isAccepted)
          .then((value) {
            value.fold(
              () async {
                await fetchRequests(isAccepted: isAccepted);
              },
              (failure) {
                emit(TimeTrackingCubitState.error(message: failure.toString()));
              },
            );
          });
    } catch (e) {
      emit(TimeTrackingCubitState.error(message: e.toString()));
    }
  }

  Future<bool?> showApprovalDialog(
    BuildContext context, {
    required bool isRejected,
    String? requestId,
  }) async {
    return await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        coloredPrint('isRejected: $isRejected');
        if (isRejected) {
          return RequestStatusDialog(
            onYesPressed: () async {
              // await showReasonOfRejectionDialog(context).then((_) async {
              Navigator.pop(context);
                await updateRequest(requestId: requestId!, isAccepted: false, );
              // });
            },
            onNoPressed: () => Navigator.pop(context, false),
            imageName: 'stop',
            title: 'Reject Request',
            iconBackgroundColor: AppColors.RED,

            content: 'Are You Sure You Want To Reject This Request ?',
          );
        } else {
          return RequestStatusDialog(
            onYesPressed: () async {
              Navigator.pop(context, true);
            },
            onNoPressed: () => Navigator.pop(context, false),
            imageName: 'check',
            iconBackgroundColor: AppColors.GREEN,
            title: 'Approve Request',
            content: 'Are You Sure You Want To Approve This Request ?',
          );
        }
      },
    );
  }

  Future<void> showSuccessDialog(BuildContext context) async {
    await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        Future.delayed(const Duration(milliseconds: 1000), () {
          if (Navigator.of(context).canPop()) {
            Navigator.of(context).pop();
          }
        });
        return const SuccessDialog();
      },
    );
  }

  Future<void> showReasonOfRejectionDialog(BuildContext context) async {
    await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return ReasonOfRejectionDialog(
          timeTrackingCubit: context.read<TimeTrackingCubit>(),
        );
      },
    );
  }

  bool canSubmit() {
    return justificationController.text.trim().isNotEmpty;
  }
}
