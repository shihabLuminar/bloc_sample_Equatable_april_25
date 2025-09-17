part of 'data_bloc.dart';

sealed class DataState extends Equatable {
  const DataState();

  @override
  List<Object> get props => [];
}

final class DataInitialState extends DataState {}

final class DataLoadingState extends DataState {}

final class DataLoadedState extends DataState {
  final Product product;

  const DataLoadedState(this.product);

  @override
  List<Object> get props => [product];
}

final class DataErrorState extends DataState {
  String message;
  DataErrorState(this.message);

  @override
  List<Object> get props => [message];
}
