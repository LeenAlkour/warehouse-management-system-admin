
import '../../../../imports.dart';

class RegisterForWarehouseKeeper {
  final AuthRepository repository;

  RegisterForWarehouseKeeper(this.repository);

  Future<Either<Failure, Unit>> call(String email, String password,String confirmPassword,String name) {
    return repository.registerForWarehouseKeeper(
      email,
       password,
       confirmPassword,
       name,
    );
  }
}