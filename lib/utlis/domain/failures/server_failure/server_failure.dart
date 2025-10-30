import 'package:freezed_annotation/freezed_annotation.dart';

part 'server_failure.freezed.dart';

@freezed
abstract class ServerFailures with _$ServerFailures {
  const factory ServerFailures.unexpected({required String message}) = _Unexpected;
  const factory ServerFailures.insufficientPermissions() = _InsufficientPermissions;
}