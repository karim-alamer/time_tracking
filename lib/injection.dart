import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get_it/get_it.dart';
import 'package:time_tracking/utlis/domain/repo/iuser_repo.dart';
import 'package:time_tracking/utlis/infrastructure/repo_imp/user_repo_imp.dart';

final getIt = GetIt.instance;

void setupLocator() {
   // Register Firestore as a singleton
  getIt.registerLazySingleton<FirebaseFirestore>(
    () => FirebaseFirestore.instance,
  );

  // Register UserRepo as a singleton that depends on Firestore
  getIt.registerLazySingleton<IUserRepo>(
    () => UserRepoImp(getIt<FirebaseFirestore>()),
  );
}