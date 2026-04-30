part of 'HomeCubit.dart';
@immutable
abstract class HomeState {
  const HomeState();
}

class InitialHomeState extends HomeState {}

////////// Categories ////////////

class CategoriesReadyState extends HomeState {
  final List<Category> dataList;
  final Map<String, Uint8List> imageCache;

  CategoriesReadyState(this.dataList, this.imageCache);
}

class CategoriesLoadState extends HomeState {}

class CategoriesSuccessState extends HomeState {
  final List<db.Category> dataList;

  const CategoriesSuccessState(this.dataList);
}

class CategoriesErrorState extends HomeState {
  final String message;

  const CategoriesErrorState(this.message);
}

////////// Account Info ////////////

class AccountInfoLoadState extends HomeState {}

class AccountInfoSuccessState extends HomeState {
  final c2.AccountInfoResponse accountInfo;

  const AccountInfoSuccessState(this.accountInfo);
}

class AccountInfoErrorState extends HomeState {
  final String message;

  const AccountInfoErrorState(this.message);
}
////////// Balance  ////////////

class BalanceSuccessState extends HomeState {
  final c3.BalanceResponse balanceResponse;

  const BalanceSuccessState(this.balanceResponse);
}

class BalanceLoadingState extends HomeState {}

class BalanceErrorState extends HomeState {
  final String message;

  const BalanceErrorState(this.message);
}

////////// Favourites  ////////////
class FavouritesLoadState extends HomeState {}

class FavouritesSuccessState extends HomeState {
  final List<Service> services;

  const FavouritesSuccessState(this.services);
}

class FavouritesErrorState extends HomeState {
  final String message;

  const FavouritesErrorState(this.message);
}

////////// App Info  ////////////

class AppInfoLoadingState extends HomeState {}

class AppInfoSuccessState extends HomeState {
  final c4.AppInfoResponse appInfoResponse;

  const AppInfoSuccessState(this.appInfoResponse);
}

class AppInfoErrorState extends HomeState {
  final String message;

  const AppInfoErrorState(this.message);
}
