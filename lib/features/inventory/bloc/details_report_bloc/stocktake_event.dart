part of 'stocktake_bloc.dart';

abstract class StocktakeEvent extends Equatable {
  const StocktakeEvent();

  @override
  List<Object> get props => [];
}

class FetchStocktake extends StocktakeEvent {
  final int id;

  const FetchStocktake({required this.id});

  @override
  List<Object> get props => [id];
}