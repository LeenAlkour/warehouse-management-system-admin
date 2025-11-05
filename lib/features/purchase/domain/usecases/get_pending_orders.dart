import 'package:admin/features/purchase/domain/entities/pending_order_entity.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../data/models/pending_order_model.dart';
import '../repositories/order_repository.dart';

class GetPendingOrders {
  final OrderRepository repository;

  GetPendingOrders(this.repository);

  Future<Either<Failure, List<PendingOrderEntity>>> call() async {
    return await repository.getPendingOrders();
  }
}