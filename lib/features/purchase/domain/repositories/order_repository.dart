import 'package:admin/features/purchase/domain/entities/completed_order_entity.dart';
import 'package:admin/features/purchase/domain/entities/pending_order_entity.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../data/models/completed_order_model.dart';
import '../../data/models/pending_order_model.dart';

abstract class OrderRepository {
  Future<Either<Failure, List<PendingOrderEntity>>> getPendingOrders();
  Future<Either<Failure, List<CompletedOrderEntity>>> getCompletedOrders();
}