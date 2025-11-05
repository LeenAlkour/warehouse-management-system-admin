import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/error/failures.dart';
import '../../../../../core/strings/failures.dart';
import '../../../../../core/strings/messages.dart';
import '../../../domain/entities/customer_registration_request_entity.dart';
import '../../../domain/repositories/repository.dart';
import '../../../domain/usecases/show_all_installments_requet_usecase.dart';
import '../../../domain/usecases/show_all_registration_request_use_case.dart';
import '../../../domain/usecases/update_request_installments_status_use_case.dart';
import '../../../domain/usecases/update_request_status_use_case.dart';
import 'all_request_reg_event.dart';
import 'all_request_reg_state.dart';

class InstallmentsRequestBloc extends Bloc<InstallmentsRequestBlocEvent, InstallmentsRequestBlocState> {
  final ShowAllInstallmentsRequetUsecase showAllInstallmentsRequetUsecase;
  final UpdateRequestInstallmentsStatusUseCase updateRequestInstallmentsStatusUseCase;

  InstallmentsRequestBloc({
    required this.showAllInstallmentsRequetUsecase,
    required this.updateRequestInstallmentsStatusUseCase,
  }) : super(InstallmentsRequestsInitialState()) {
    on<InstallmentsRequestBlocEvent>((event, emit) async {
      if (event is GetAllInstallmentsRequestRegEvent) {
        emit(LoadingInstallmentsRequestsState());

        final result = await showAllInstallmentsRequetUsecase();
        emit(_mapFailureOrItemsToState(result));
      }

      else if (event is UpdateInstallmentsStatusEvent) {
        // نرسل حالة تحميل أو نتركها حسب رغبتك
         emit(LoadingInstallmentsRequestsState());

        final result = await updateRequestInstallmentsStatusUseCase(event.status, event.id);

        // إما رسالة نجاح أو فشل
        final messageOrError = _eitherDoneMessageOrErrorState(result, UPDATE_REQUEST_SUCCESS_MESSAGE);
        emit(messageOrError);

        // ثم نطلب البيانات من جديد لتحديث القائمة
        final reloadResult = await showAllInstallmentsRequetUsecase();
        emit(_mapFailureOrItemsToState(reloadResult));
      }
    });
  }

  String _mapFailureToMessage(Failure failure) {
    switch (failure.runtimeType) {
      case ServerFailure:
        return SERVER_FAILURE_MESSAGE;
      case OfflineFailure:
        return OFFLINE_FAILURE_MESSAGE;
      default:
        return "Unexpected Error , Please try again later .";
    }
  }

  InstallmentsRequestBlocState _mapFailureOrItemsToState(
      Either<Failure, List<CustomerRegistrationRequestEntity>> either) {
    return either.fold(
          (failure) => ErrorInstallmentsRequestsState(message: _mapFailureToMessage(failure)),
          (requests) => LoadedInstallmentsRequestsState(requests: requests),
    );
  }

  InstallmentsRequestBlocState _eitherDoneMessageOrErrorState(
      Either<Failure, Unit> either, String message) {
    return either.fold(
          (failure) => ErrorUpdateStatusState(message: _mapFailureToMessage(failure)),
          (_) => MessageUpdateInstallmentsStatusState(message: message),
    );
  }
}
