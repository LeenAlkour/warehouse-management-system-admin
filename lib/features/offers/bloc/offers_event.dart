
import '../model/offer_model.dart';

abstract class OffersEvent {}

class LoadOffersEvent extends OffersEvent {
  String type;
  LoadOffersEvent({required this.type});
}

class AddOfferEvent extends OffersEvent {
  final Offer offer;

  AddOfferEvent(this.offer);
}

class UpdateOfferEvent extends OffersEvent {
 bool status;
 int offerId;

  UpdateOfferEvent({required this.offerId,required this.status});
}

class DeleteOfferEvent extends OffersEvent {
  final int offerId;

  DeleteOfferEvent(this.offerId);
}

class SearchOffersEvent extends OffersEvent {
  final String query;

  SearchOffersEvent(this.query);
}

class FilterOffersEvent extends OffersEvent {
  final String status;

  FilterOffersEvent(this.status);
}