
part of 'ReportsCubit.dart';

@immutable
abstract class ReportsState {
  const ReportsState();
}

class InitialReportsState extends ReportsState {
}


////////// Pending bills ////////////

class PendingBillsLoadState extends ReportsState {}

class PendingBillsSuccessState extends ReportsState {
  final PendingBillsResponse pendingBillsResponse;

  const PendingBillsSuccessState(this.pendingBillsResponse);
}

class PendingBillsErrorState extends ReportsState {
  final String message;

  const PendingBillsErrorState(this.message);
}