final String addItemToCart = r'''
mutation AddItemToCart($cartId: String!, $productId: String!, $userId: String!) {
    addItem(
        command: {
            cartId: $cartId
            storeId: "alkhbaz"
            userId: $userId
            productId: $productId
            quantity: 1
        }
    ) {
        id
    }
}
''';

final String removeItemFromCart = r'''
mutation RemoveCartItem($lineItemId: String!, $cartId: String!, $userId: String!) {
    removeCartItem(
        command: {
          lineItemId: $lineItemId,
          cartId: $cartId,
          storeId: "alkhbaz",
          userId: $userId 
            }
    ) {
        id
        warnings {
            errorCode
            errorMessage
            objectId
            objectType
        }
    }
}
''';
