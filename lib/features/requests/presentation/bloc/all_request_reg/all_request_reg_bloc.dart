import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/error/failures.dart';
import '../../../../../core/strings/failures.dart';
import '../../../../../core/strings/messages.dart';
import '../../../domain/entities/customer_registration_request_entity.dart';
import '../../../domain/usecases/show_all_registration_request_use_case.dart';
import '../../../domain/usecases/update_request_status_use_case.dart';
import 'all_request_reg_event.dart';
import 'all_request_reg_state.dart';

class RequestBloc extends Bloc<RequestBlocEvent, RequestBlocState> {
  final ShowAllRegistrationRequestUseCase showAllRegistrationRequestUseCase;
  final UpdateRequestStatusUseCase updateRequestStatusUseCase;

  RequestBloc({
    required this.showAllRegistrationRequestUseCase,
    required this.updateRequestStatusUseCase,
  }) : super(RequestsInitialState()) {
    on<RequestBlocEvent>((event, emit) async {
      if (event is GetAllRequestRegEvent) {
        emit(LoadingRequestsState());

        final result = await showAllRegistrationRequestUseCase();
        emit(_mapFailureOrItemsToState(result));
      }

      else if (event is UpdateStatusEvent) {
        // نرسل حالة تحميل أو نتركها حسب رغبتك
         emit(LoadingRequestsState());

        final result = await updateRequestStatusUseCase(event.status, event.id);

        // إما رسالة نجاح أو فشل
        final messageOrError = _eitherDoneMessageOrErrorState(result, UPDATE_REQUEST_SUCCESS_MESSAGE);
        emit(messageOrError);

        // ثم نطلب البيانات من جديد لتحديث القائمة
        final reloadResult = await showAllRegistrationRequestUseCase();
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

  RequestBlocState _mapFailureOrItemsToState(
      Either<Failure, List<CustomerRegistrationRequestEntity>> either) {
    return either.fold(
          (failure) => ErrorRequestsState(message: _mapFailureToMessage(failure)),
          (requests) => LoadedRequestsState(requests: requests),
    );
  }

  RequestBlocState _eitherDoneMessageOrErrorState(
      Either<Failure, Unit> either, String message) {
    return either.fold(
          (failure) => ErrorUpdateStatusState(message: _mapFailureToMessage(failure)),
          (_) => MessageUpdateStatusState(message: message),
    );
  }
}
