import 'package:dartz/dartz.dart';
import 'package:time_tracking/utlis/domain/failures/server_failure/server_failure.dart';
import 'package:time_tracking/utlis/infrastructure/models/request_model/request_model.dart';

abstract class IUserRepo {
  Future<Either<ServerFailures, List<RequestModel>>> fetchUserRequests({
    String? type,
  });
  Future<Option<ServerFailures>> updateRequest({
    required String requestId,
    required bool isAccepted,
  });
}
