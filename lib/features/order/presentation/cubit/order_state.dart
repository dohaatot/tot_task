abstract class OrderState {}

class OrderInitial extends OrderState {}

class OrderLoading extends OrderState {}

class OrderError extends OrderState {
  final String message;
  OrderError(this.message);
}
 class OrderLoaded extends OrderState {
   final List<dynamic> orders;
   OrderLoaded(this.orders);
 }