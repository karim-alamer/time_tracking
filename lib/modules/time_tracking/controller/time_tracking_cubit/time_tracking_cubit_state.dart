import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:time_tracking/utlis/infrastructure/models/request_model/request_model.dart';

part 'time_tracking_cubit_state.freezed.dart';

@freezed
abstract class TimeTrackingCubitState with _$TimeTrackingCubitState {
  const factory TimeTrackingCubitState.init() = _Init;
  const factory TimeTrackingCubitState.loading() = _Loading;
  const factory TimeTrackingCubitState.loaded({
    required List<RequestModel> requests,
    bool? requestApproved,
  }) = _Loaded;
  const factory TimeTrackingCubitState.error({required String message}) =
      _Error;
}
