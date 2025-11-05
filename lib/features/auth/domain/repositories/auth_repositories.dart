import '../../../../imports.dart';


abstract class AuthRepository {
  Future<Either<Failure, UserEntity>> login(String email, String password);
  Future<Either<Failure, Unit>> registerForWarehouseKeeper(
    String email,
    String password,
    String confirmPassword,
    String name,
  );
  Future<Either<Failure, void>> logout();
}
