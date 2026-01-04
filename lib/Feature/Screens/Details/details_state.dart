part of 'details_cubit.dart';

@immutable
sealed class DetailsState {}

final class DetailsInitial extends DetailsState {}
final class DetailsLoading extends DetailsState {}
final class DetailsSuccess extends DetailsState {
  final Products product;
  DetailsSuccess(this.product);
}
final class DetailsFailure extends DetailsState {
  final String Msg ;
  DetailsFailure(this.Msg);
}

