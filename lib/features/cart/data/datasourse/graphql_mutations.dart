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
        itemsCount
         items {
            id
            name
        }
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
        itemsCount
        itemsCount
        items {
            id
            name
        }
         warnings {
            errorCode
            errorMessage
            objectId
            objectType
        }
    }
}
''';

final String changeQuantityMutation = r'''
mutation ChangeCartItemQuantity($quantity: Int!, $lineItemId: String!, $cartId: String!, $userId: String!) {
    changeCartItemQuantity(
        command: {
            storeId: "alkhbaz"
            userId: $userId
            cartId: $cartId
            lineItemId: $lineItemId
            quantity: $quantity
        }
    ) {
        id
        itemsCount
        itemsQuantity
        items {
            id
            imageUrl
            name
            quantity
        }
    }
}

''';

final addAddressMutation = r'''
mutation AddOrUpdateCartAddress ($cartId: String!, $userId: String!, $city: String!, $countryName: String!, $line1: String!, $firstName: String!, $lastName: String!, $email: String!, $phone: String!) {
    addOrUpdateCartAddress(
        command: {
            address: {
              city: $city
              countryName: $countryName
              line1: $line1
              firstName: $firstName
              lastName: $lastName
              email: $email
              phone: $phone
            }
            storeId: "alkhbaz"
            userId: $userId
            cartId: $cartId
        }
    ) {
        id
        name
    }
}

''';
