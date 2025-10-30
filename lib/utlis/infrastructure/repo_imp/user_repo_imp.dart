import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/services.dart';
import 'package:time_tracking/utlis/domain/failures/server_failure/server_failure.dart';
import 'package:time_tracking/utlis/domain/repo/iuser_repo.dart';
import 'package:time_tracking/utlis/infrastructure/models/request_model/request_model.dart';

class UserRepoImp extends IUserRepo {
  UserRepoImp(this.firestore);
  final FirebaseFirestore firestore;

  
@override
  Future<Either<ServerFailures, List<RequestModel>>> fetchUserRequests({
    String? type,
  }) async {
    try {
      Query<Map<String, dynamic>> query = firestore.collection('requests');
      if (type != null && type.isNotEmpty) {
        String end =
            type.substring(0, type.length - 1) +
            String.fromCharCode(type.codeUnitAt(type.length - 1) + 1);
        query = query
            .where('type', isGreaterThanOrEqualTo: type)
            .where('type', isLessThan: end);
      }

      final snapshot = await query.get();

      final requests = snapshot.docs.map((doc) {
        final data = doc.data();
        return RequestModel.fromJson({'id': doc.id, ...data});
      }).toList();

      return right(requests);
    } on PlatformException catch (e) {
      if ((e.message ?? '').contains('PERMISSION_DENIED')) {
        return left(const ServerFailures.insufficientPermissions());
      } else {
        return left(
          ServerFailures.unexpected(
            message: e.message ?? 'An unexpected error occurred.',
          ),
        );
      }
    } catch (e) {
      return left(ServerFailures.unexpected(message: e.toString()));
    }
  }
    

  @override
  Future<Option<ServerFailures>> updateRequest({
    required String requestId,
    required bool isAccepted,
  }) async {
    try {
      await firestore.collection('requests').doc(requestId).update({
        'state': isAccepted ? 'Approved' : 'Rejected',
      });

      return none();
    } on PlatformException catch (e) {
      if ((e.message ?? '').contains('PERMISSION_DENIED')) {
        return some(const ServerFailures.insufficientPermissions());
      } else {
        return some(
          ServerFailures.unexpected(
            message: e.message ?? 'An unexpected error occurred.',
          ),
        );
      }
    } catch (e) {
      return some(ServerFailures.unexpected(message: e.toString()));
    }
  }
}
