
import '../model/offer_model.dart';

abstract class OffersState {}

class OffersInitial extends OffersState {}

class OffersLoading extends OffersState {}

class OffersLoaded extends OffersState {
  final List<Offer> offers;
  final List<Offer> filteredOffers;

  OffersLoaded(this.offers, this.filteredOffers);
}

class OffersError extends OffersState {
  final String message;

  OffersError(this.message);
}

class OfferAdded extends OffersState {
  final Offer offer;

  OfferAdded(this.offer);
}

class OfferUpdated extends OffersState {
  final Offer offer;

  OfferUpdated(this.offer);
}

class OfferDeleted extends OffersState {
  final int offerId;

  OfferDeleted(this.offerId);
}

class OffersEmpty extends OffersState {}