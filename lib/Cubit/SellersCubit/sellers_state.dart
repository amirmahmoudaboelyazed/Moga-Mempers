part of 'sellers_cubit.dart';

@immutable
abstract class SellersState { const SellersState();}

class SellersInitial extends SellersState {}

  ////////// Seller Golden points State ////////////

  class SellerGoldenPointsLoadState extends SellersState {}

  class SellerGoldenPointsSuccessState extends SellersState {

  final GoldenPointsCreditResponse pointsCreditResponse;

  const SellerGoldenPointsSuccessState(this.pointsCreditResponse);
  }

  class SellerGoldenPointsErrorState extends SellersState {
  final String message;

  const SellerGoldenPointsErrorState(this.message);
  }

////////// Web temp code ////////////

class WebTempCodeLoadState extends SellersState {}

class WebTempCodeSuccessState extends SellersState {
  final WebTemCodeResponse webTemCodeResponse;

  const WebTempCodeSuccessState(this.webTemCodeResponse);
}

class WebTempCodeErrorState extends SellersState {
  final String message;

  const WebTempCodeErrorState(this.message);
}

