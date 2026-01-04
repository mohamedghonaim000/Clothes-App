part of 'home_cubit.dart';

sealed class HomeState {}

final class HomeInitial extends HomeState {}
final class HomeLoading extends HomeState{}
final class HomeSuccess extends HomeState{
  final List<Products> productList ;
  final List<String> categoryList ;

  HomeSuccess({required this.productList , required this.categoryList});
}
final class HomeFailure extends HomeState{
  final String errMsg;
  HomeFailure(this.errMsg);
}
