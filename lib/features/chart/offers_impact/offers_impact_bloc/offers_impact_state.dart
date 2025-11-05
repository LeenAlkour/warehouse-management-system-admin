import '../offer_impact_model.dart';

abstract class OffersImpactState {}

class OffersImpactInitial extends OffersImpactState {}

class OffersImpactLoading extends OffersImpactState {}

class OffersImpactLoaded extends OffersImpactState {
  final List<OfferImpact> offers;

  OffersImpactLoaded({required this.offers});
}

class OffersImpactError extends OffersImpactState {
  final String message;

  OffersImpactError({required this.message});
}