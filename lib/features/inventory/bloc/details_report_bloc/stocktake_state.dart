part of 'stocktake_bloc.dart';

abstract class StocktakeState extends Equatable {
  const StocktakeState();

  @override
  List<Object> get props => [];
}

class StocktakeInitial extends StocktakeState {}

class StocktakeLoading extends StocktakeState {}

class StocktakeLoaded extends StocktakeState {
  final Stocktake stocktake;

  const StocktakeLoaded({required this.stocktake});

  @override
  List<Object> get props => [stocktake];
}

class StocktakeError extends StocktakeState {
  final String message;

  const StocktakeError({required this.message});

  @override
  List<Object> get props => [message];
}