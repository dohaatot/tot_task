abstract class HomeStates {}

class HomeInitial extends HomeStates {}

class HomeLoading extends HomeStates {}

class HomeLoaded extends HomeStates {}

class ProfileLoading extends HomeStates {}

class ProfileLoaded extends HomeStates {
  final List addresses;
  final Map<dynamic, dynamic> userData;
  ProfileLoaded(this.addresses, this.userData);
}

class AddressAdded extends HomeStates {}

class ProfileError extends HomeStates {
  final String message;
  ProfileError(this.message);
}

class CategoriesLoading extends HomeStates {}

class HomeCategoriesLoaded extends HomeStates {
  final List categories;
  HomeCategoriesLoaded(this.categories);
}

class HomeProductsLoaded extends HomeStates {
  final List products;
  HomeProductsLoaded(this.products);
}

class NetworkError extends HomeStates {}

class HomeError extends HomeStates {
  final String message;
  HomeError(this.message);
}
