import 'package:admin/features/auth/domain/usecases/logout_usecase.dart';
import 'package:bloc/bloc.dart';
import '../../../../core/error/failures.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/register_for_warehouse_keeper.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBlocForWarehouseKeeper extends Bloc<AuthEventForWarehouseKeeper, AuthStateForWarehouseKeeper> {
  final RegisterForWarehouseKeeper registerForWarehouseKeeper;

  AuthBlocForWarehouseKeeper( {required this.registerForWarehouseKeeper,})
    : super(AuthInitial()) {
    on<RegisterEvent>(_onLoginEvent);
  }

  Future<void> _onLoginEvent(RegisterEvent event, Emitter<AuthStateForWarehouseKeeper> emit) async {
    emit(AuthLoading());

    final result = await registerForWarehouseKeeper(event.email,
      event.password,
      event.confirmPassword,
      event.name,);

    result.fold(
      (failure) => emit(AuthError(_mapFailureToMessage(failure))),
      (user) => emit(AuthSuccess("تم انشاء حساب امين مستودع ")),
    );
  }

  String _mapFailureToMessage(Failure failure) {
    switch (failure.runtimeType) {
      case ServerFailure _:
        return 'حدث خطأ في الخادم';

      default:
        return 'حدث خطأ غير متوقع';
    }
  }
}
