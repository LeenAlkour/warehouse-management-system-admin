import 'package:admin/features/purchase/domain/entities/completed_order_entity.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../data/models/completed_order_model.dart';
import '../repositories/order_repository.dart';

class GetCompletedOrders {
  final OrderRepository repository;

  GetCompletedOrders(this.repository);

  Future<Either<Failure, List<CompletedOrderEntity>>> call() async {
    return await repository.getCompletedOrders();
  }
}