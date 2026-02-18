import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:tot_task/core/constant/constants.dart';
import 'package:tot_task/core/helpers/cache_helper.dart';
import 'package:tot_task/features/cart/data/datasourse/graphql_mutations.dart';
import 'package:tot_task/features/cart/data/datasourse/graphql_queries.dart';
import 'package:tot_task/features/cart/presentation/widgets/checkout_dialogs.dart';
import 'package:tot_task/features/order/data/datasourse/graphql_mutations.dart';

import '../../domain/entities/cart_item.dart';
import 'states.dart';

class CartCubit extends Cubit<CartState> {
  final TextEditingController discountController = TextEditingController();
  final Map<String, CartItem> _cartItems = {};
  final Map<String, double> discounts = {
    "SAVE10": 0.10,
    "WELCOME20": 0.20,
    "FREESHIP": 0.05,
  };
  String? _appliedDiscountCode;
  bool isAppliedDiscount = false;

  CartCubit() : super(CartInitial());

  @override
  Future<void> close() {
    discountController.dispose();
    return super.close();
  }

  static CartCubit get(context) => BlocProvider.of(context);

  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController countryController = TextEditingController();
  final TextEditingController addressController = TextEditingController();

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

  double shippingFee = 0.0;
  double get totalPrice {
    if (_appliedDiscountCode != null &&
        discounts.containsKey(_appliedDiscountCode)) {
      final discount = discounts[_appliedDiscountCode]!;
      return (_baseTotal - (_baseTotal * discount)) + shippingFee;
    }
    return _baseTotal + shippingFee;
  }

  double get subTotal => _baseTotal;
  bool addedaddresses = false;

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

  final secureStorage = FlutterSecureStorage();

  Future<String?> getToken() async {
    token = await secureStorage.read(key: 'access_token');
    log(token.toString());
    return token;
  }

  Future<void> loadCart() async {
    emit(CartLoading());
    cartItemsList.clear();
    final userId = await CacheHelper.getData(key: 'userId');

    if (token == null) await getToken();

    try {
      final result = await client.value.query(
        QueryOptions(
          document: gql(fetchCartQuery),
          variables: {'userId': userId},
        ),
      );
      final cartData = result.data?['cart'];
      final cartId = cartData?['id'];
      addedaddresses = (cartData?['shipments']).isEmpty ? false : true;

      if (addedaddresses) {
        shippmentAddres =
            cartData?['shipments']?[0]?["deliveryAddress"]?["line1"];
      } else {
        final defaultAddress = await CacheHelper.getData(key: 'defaultAddress');
        shippmentAddres = defaultAddress;
        addedaddresses = true;
      }

      cartCount = cartData?['itemsCount'];

      await CacheHelper.putString(key: 'cartId', value: cartId);
      await CacheHelper.putInt(key: 'cartCount', value: cartCount);

      final List<dynamic> items = cartData?['items'] ?? [];
      shippingFee = cartData?['shippingPrice']['amount'] ?? 0.0;

      final List<CartItem> cartItems =
          items.map((item) {
            return CartItem(
              category: '',
              image: item['imageUrl'] ?? '',
              title: item['name'] ?? '',
              productId: item['id'],
              price: (item['listPrice']?['amount'] ?? 0).toDouble(),
              quantity: item['quantity'] ?? 1,
            );
          }).toList();

      _cartItems.addEntries(cartItems.map((e) => MapEntry(e.productId, e)));

      emit(CartUpdated());
    } catch (e) {
      emit(CartError("Failed to load cart"));
    }
  }

  Future<void> addItem(CartItem item) async {
    emit(AddToCartCartLoading(productId:item.productId ));
    String cartId = await CacheHelper.getData(key: 'cartId') ?? '';
    final String? userId = await CacheHelper.getData(key: 'userId');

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

    log(result.data.toString());
    cartCount = result.data?['addItem']['itemsCount'];
    await CacheHelper.putInt(key: 'cartCount', value: cartCount);

    final existingItem = _cartItems[item.productId];
    final updatedItem =
        existingItem != null
            ? existingItem.copyWith(quantity: existingItem.quantity + 1)
            : item;

    _cartItems[item.productId] = updatedItem;

    try {
      if (existingItem != null) {
        //   await updateCartItemUseCase(updatedItem);
      } else {
        //   await addCartItemUseCase(item);
      }

      emit(CartUpdated());
    } catch (e) {
      emit(CartError("Failed to add item"));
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
      cartCount = result.data?['addItem']['itemsCount'];
      await CacheHelper.putInt(key: 'cartCount', value: cartCount);
    } catch (e) {
      emit(CartError("Failed to delete item"));
    }

    try {
      emit(CartUpdated());
    } catch (e) {
      emit(CartError("Failed to delete item"));
    }
  }

  Future<void> changeCartItemQuantity(String productId, String type) async {
    String cartId = await CacheHelper.getData(key: 'cartId') ?? '';
    final String? userId = await CacheHelper.getData(key: 'userId');
    final existingItem = _cartItems[productId];
    late final int updatedQuantity;
    if (existingItem == null) return;

    if (type == 'add') {
      updatedQuantity = existingItem.quantity + 1;
    } else {
      updatedQuantity = existingItem.quantity - 1;
    }

    try {
      if (updatedQuantity > 0) {
        final updatedItem = existingItem.copyWith(quantity: updatedQuantity);
        _cartItems[productId] = updatedItem;
        await client.value.mutate(
          MutationOptions(
            document: gql(changeQuantityMutation),
            variables: {
              'cartId': cartId,
              'lineItemId': productId,
              'userId': userId,
              'quantity': updatedQuantity,
            },
          ),
        );
        emit(CartUpdated());
      } else {
        await deleteItem(productId);
      }
    } catch (e) {
      emit(CartError("Failed to remove item"));
    }
  }

  Future<void> addAddress() async {
    final String cartId = await CacheHelper.getData(key: 'cartId') ?? '';
    final String userId = await CacheHelper.getData(key: 'userId') ?? '';
    final String firstName = await CacheHelper.getData(key: 'firstName') ?? '';
    final String lastName = await CacheHelper.getData(key: 'lastName') ?? '';
    final String email = await CacheHelper.getData(key: 'email') ?? '';
    final String phone = await CacheHelper.getData(key: 'phone') ?? '';
    String? city;
    String? country;
    String? address;

    if (userId.isEmpty || cartId.isEmpty) {
      emit(CartError("Missing cart or user ID."));
      return;
    }
    if (addressController.text.isEmpty &&
        cityController.text.isEmpty &&
        countryController.text.isEmpty) {
      city = await CacheHelper.getData(key: 'defaultCity');
      country = await CacheHelper.getData(key: 'defaultCountry');
      address = await CacheHelper.getData(key: 'defaultAddress');
    } else {
      city = cityController.text;
      country = countryController.text;
      address = addressController.text;
    }

    print(city);
    print(country);
    print(address);
    print(userId);
    print(cartId);
    print(firstName);
    print(lastName);
    print(email);
    print(phone);

    try {
      final result = await client.value.mutate(
        MutationOptions(
          document: gql(addCartShipment),
          variables: {
            'cartId': cartId,
            'userId': userId,
            'city': city,
            'countryName': country,
            'line1': address,
            'firstName': firstName,
            'lastName': lastName,
            'email': email,
            'phone': phone,
          },
        ),
      );
      log(result.data.toString());

      if (result.hasException) {
        print('qqqqqqqqqqqqqqqqq');
        print(result.exception?.graphqlErrors.first.message);

        emit(
          CartError(
            "Failed to add address: ${result.exception?.graphqlErrors.first.message ?? 'Unknown error'}",
          ),
        );
        return;
      }

      final shippingPrice =
          result.data?['addOrUpdateCartShipment']?['shippingPrice']?['amount'];
      if (shippingPrice != null) {
        shippingFee = shippingPrice;
        addedaddresses = true;
        shippmentAddres = addressController.text;
        final shippmentId =
            result.data?['addOrUpdateCartShipment']?['shipments']?[0]['id'];
        await CacheHelper.putString(key: 'shippmentId', value: shippmentId);
        emit(CartUpdated());
      } else {
        emit(CartError("Failed to retrieve shipping price."));
      }
    } catch (e) {
      print(e.toString());
      emit(CartError("Unexpected error occurred"));
    }
  }

  Future<void> updateAddress() async {
    final String cartId = await CacheHelper.getData(key: 'cartId') ?? '';
    final String userId = await CacheHelper.getData(key: 'userId') ?? '';
    final String shippmentId =
        await CacheHelper.getData(key: 'shippmentId') ?? '';
    final String firstName = await CacheHelper.getData(key: 'firstName') ?? '';
    final String lastName = await CacheHelper.getData(key: 'lastName') ?? '';
    final String email = await CacheHelper.getData(key: 'email') ?? '';
    final String phone = await CacheHelper.getData(key: 'phone') ?? '';
    String? city = await CacheHelper.getData(key: 'defaultCity');
    String? country = await CacheHelper.getData(key: 'defaultCountry');
    String? address = await CacheHelper.getData(key: 'defaultAddress');

    if (userId.isEmpty || cartId.isEmpty) {
      emit(CartError("Missing cart or user ID."));
      return;
    }

    try {
      final result = await client.value.mutate(
        MutationOptions(
          document: gql(updateCartShipment),
          variables: {
            'id': shippmentId,
            'cartId': cartId,
            'userId': userId,
            'city': city,
            'countryName': country,
            'line1': address,
            'firstName': firstName,
            'lastName': lastName,
            'email': email,
            'phone': phone,
          },
        ),
      );
      log(result.data.toString());

      if (result.hasException) {
        emit(
          CartError(
            "Failed to add address: ${result.exception?.graphqlErrors.first.message ?? 'Unknown error'}",
          ),
        );
        return;
      }

      final shippingPrice =
          result.data?['addOrUpdateCartShipment']?['shippingPrice']?['amount'];
      if (shippingPrice != null) {
        shippingFee = shippingPrice;
        addedaddresses = true;
        shippmentAddres = addressController.text;
        emit(CartUpdated());
      } else {
        emit(CartError("Failed to retrieve shipping price."));
      }
    } catch (e) {
      emit(CartError("Unexpected error occurred"));
    }
  }

  Future<void> updateOrderProperties(String orderId) async {
    final result = await client.value.mutate(
      MutationOptions(
        document: gql(updateOrderDynamicProperties),
        variables: {'orderId': orderId},
      ),
    );
    print(result.data.toString());
  }

  Future<void> checkout(BuildContext context) async {
    try {
      final cartId = await CacheHelper.getData(key: 'cartId');

      (addedaddresses) ? await addAddress() : null;
      final result = await client.value.mutate(
        MutationOptions(
          document: gql(createOrder),
          variables: {'cartId': cartId},
        ),
      );
      if (result.hasException) {
        emit(CartError(result.exception.toString()));
        return;
      }
      final orderId = result.data?['createOrderFromCart']?['id'];
      if (orderId != null) {
        await CacheHelper.putString(key: 'orderId', value: orderId);
        await updateOrderProperties(orderId);
      }
      showSuccessDialog(context, totalPrice);
      await CacheHelper.removeData(key: 'shippmentId');

      emit(CartCheckedOut());
    } catch (e) {
      emit(CartError("Failed to checkout"));
    }
  }

  Future<void> clearCart() async {
    _cartItems.clear();
    try {
      emit(CartUpdated());
    } catch (e) {
      emit(CartError("Failed to clear cart"));
    }
  }
}
