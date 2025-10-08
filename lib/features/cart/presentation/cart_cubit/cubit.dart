import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:tot_task/core/constant/constants.dart';
import 'package:tot_task/core/helpers/cache_helper.dart';
import 'package:tot_task/features/cart/data/datasourse/graphql_mutations.dart';
import 'package:tot_task/features/cart/data/datasourse/graphql_queries.dart';

import '../../domain/entities/cart_item.dart';
import '../../domain/usecases/cart_usecases.dart';
import 'states.dart';

class CartCubit extends Cubit<CartState> {
  final GetAllCartItems getAllCartItemsUseCase;
  final AddCartItem addCartItemUseCase;
  final UpdateCartItem updateCartItemUseCase;
  final DeleteCartItem deleteCartItemUseCase;
  final ClearCart clearCartUseCase;
  final TextEditingController discountController = TextEditingController();
  final Map<String, CartItem> _cartItems = {};
  final Map<String, double> discounts = {
    "SAVE10": 0.10,
    "WELCOME20": 0.20,
    "FREESHIP": 0.05,
  };
  String? _appliedDiscountCode;
  bool isAppliedDiscount = false;

  CartCubit(
    this.getAllCartItemsUseCase,
    this.addCartItemUseCase,
    this.updateCartItemUseCase,
    this.deleteCartItemUseCase,
    this.clearCartUseCase,
  ) : super(CartInitial());

  @override
  Future<void> close() {
    discountController.dispose();
    return super.close();
  }

  static CartCubit get(context) => BlocProvider.of(context);

  Map<String, CartItem> get items => _cartItems;
  bool isInCart(String productId) => _cartItems.containsKey(productId);
  int getQuantity(String productId) => _cartItems[productId]?.quantity ?? 0;
  int get totalQuantity =>
      _cartItems.values.fold(0, (sum, item) => sum + item.quantity);
  List<CartItem> get cartItemsList => _cartItems.values.toList();

  double get _baseTotal => _cartItems.values.fold(
    0,
    (sum, item) => sum + (item.price * item.quantity),
  );

  String? get appliedDiscountCode => _appliedDiscountCode;

  double get totalPrice {
    if (_appliedDiscountCode != null &&
        discounts.containsKey(_appliedDiscountCode)) {
      final discount = discounts[_appliedDiscountCode]!;
      return _baseTotal - (_baseTotal * discount);
    }
    return _baseTotal;
  }

  void applyDiscount(String code) {
    if (discounts.containsKey(code)) {
      isAppliedDiscount = true;
      _appliedDiscountCode = code;
      emit(CartUpdated());
    }
  }

  void removeDiscount() {
    discountController.clear();
    _appliedDiscountCode = null;
    isAppliedDiscount = false;
    emit(CartDiscountRemoved());
  }

  Future<void> init() async => loadCart();

  Future<void> loadCart() async {
    emit(CartLoading());
    final userId = await CacheHelper.getData(key: 'userId');
    try {
      final result = await client.value.query(
        QueryOptions(
          document: gql(fetchCartQuery),
          variables: {'userId': userId},
        ),
      );

      final cartData = result.data?['cart'];
      final cartId = result.data?['cart']['id'];
      await CacheHelper.putString(key: 'cartId', value: cartId);

      final List<dynamic> items = cartData?['items'] ?? [];

      final List<CartItem> cartItems =
          items.map((item) {
            final product = item['product'];
            return CartItem(
              category: product['productType'] ?? '',
              image: product['imgSrc'] ?? '',
              title: product['name'] ?? '',
              productId: product['id'].toString(),
              price: (product['price']?['actual']?['amount'] ?? 0).toDouble(),
              quantity: 1,
            );
          }).toList();

      _cartItems.addEntries(cartItems.map((e) => MapEntry(e.productId, e)));

      emit(CartUpdated());
    } catch (e) {
      emit(CartError("Failed to load cart"));
    }
  }

  Future<void> addItem(CartItem item) async {
    String cartId = await CacheHelper.getData(key: 'cartId') ?? '';
    final String? userId = await CacheHelper.getData(key: 'userId');
    print(userId);

    if (cartId == '') {
      await loadCart();
      cartId = await CacheHelper.getData(key: 'cartId') ?? '';
    }
    final result = await client.value.mutate(
      MutationOptions(
        document: gql(addItemToCart),
        variables: {
          'cartId': cartId,
          'productId': item.productId,
          'userId': userId,
        },
      ),
    );

    final existingItem = _cartItems[item.productId];
    final updatedItem =
        existingItem != null
            ? existingItem.copyWith(quantity: existingItem.quantity + 1)
            : item;

    _cartItems[item.productId] = updatedItem;

    try {
      if (existingItem != null) {
        await updateCartItemUseCase(updatedItem);
      } else {
        await addCartItemUseCase(item);
      }

      emit(CartUpdated());
    } catch (e) {
      emit(CartError("Failed to add item"));
    }
  }

  Future<void> removeItem(String productId) async {
    final existingItem = _cartItems[productId];
    if (existingItem == null) return;

    final updatedQuantity = existingItem.quantity - 1;

    try {
      if (updatedQuantity > 0) {
        final updatedItem = existingItem.copyWith(quantity: updatedQuantity);
        _cartItems[productId] = updatedItem;
        await updateCartItemUseCase(updatedItem);
      } else {
        _cartItems.remove(productId);
        await deleteCartItemUseCase(productId);
      }
      emit(CartUpdated());
    } catch (e) {
      emit(CartError("Failed to remove item"));
    }
  }

  Future<void> deleteItem(String productId) async {
    if (!_cartItems.containsKey(productId)) return;

    final cartId = await CacheHelper.getData(key: 'cartId');
    final userId = await CacheHelper.getData(key: 'userId');
    _cartItems.remove(productId);
    try {
      final result = await client.value.mutate(
        MutationOptions(
          document: gql(removeItemFromCart),
          variables: {
            'lineItemId': productId,
            'cartId': cartId,
            'userId': userId,
          },
        ),
      );
    } catch (e) {}

    try {
      await deleteCartItemUseCase(productId);
      emit(CartUpdated());
    } catch (e) {
      emit(CartError("Failed to delete item"));
    }
  }

  Future<void> clearCart() async {
    _cartItems.clear();
    try {
      await clearCartUseCase();
      emit(CartUpdated());
    } catch (e) {
      emit(CartError("Failed to clear cart"));
    }
  }
}
