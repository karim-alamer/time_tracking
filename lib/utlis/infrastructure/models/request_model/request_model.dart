import 'package:freezed_annotation/freezed_annotation.dart';

part 'request_model.freezed.dart';
part 'request_model.g.dart';

@freezed
abstract class RequestModel with _$RequestModel {
  const factory RequestModel({
    required String id,
    required String type,
    required String name,
    required String jobTitle,
    required String department,
    String? timeframe,
    required String requestDate,
    String? totalTime,
    String? checkIn,
    String? checkOut,
    String? state,
  }) = _RequestModel;

  factory RequestModel.fromJson(Map<String, dynamic> json) =>
      _$RequestModelFromJson(json);
}
