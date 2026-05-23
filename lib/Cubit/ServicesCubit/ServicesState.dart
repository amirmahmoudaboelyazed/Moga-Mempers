
part of 'ServicesCubit.dart';

@immutable
abstract class ServicesState {
  const ServicesState();
}

class InitialServicesState extends ServicesState {}

class ErrorState extends ServicesState {
  final String message;

  const ErrorState(this.message);
}
class LoadState extends ServicesState {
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
class ProvidersSuccessState extends ServicesState {
  final List<Provider> dataList;

  const ProvidersSuccessState(this.dataList);
}

class ServicesSuccessState extends ServicesState {
  final List<Service> dataList;

  const ServicesSuccessState(this.dataList);
}

class ParameterSuccessState extends ServicesState {
  final List<Parameter> dataList;

  const ParameterSuccessState(this.dataList);
}

class ParameterDynamicSuccessState extends ServicesState {
  final List<Parameters> dynamicList;

  const ParameterDynamicSuccessState(this.dynamicList);
}

// class ContactsSuccessState extends ServicesState {
//   final List<Contact> contacts;
//
//   const ContactsSuccessState(this.contacts);
// }


class FavSuccessState extends ServicesState {
  final Service? service;

  const FavSuccessState(this.service);
}