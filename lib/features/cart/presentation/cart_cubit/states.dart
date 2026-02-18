abstract class CartState {}

class CartInitial extends CartState {}

class CartUpdated extends CartState {}

class CartDiscountRemoved extends CartState {}

class CartLoading extends CartState {}

class AddToCartCartLoading extends CartState {
  String productId;

  AddToCartCartLoading({required this.productId});
}

class CartCheckedOut extends CartState {}

class CartError extends CartState {
  final String message;
  CartError(this.message);
}
