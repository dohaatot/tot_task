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

final addCartShipment = r'''
mutation AddOrUpdateCartShipment($userId: String!, $cartId: String!, $city: OptionalString, $countryName: OptionalString, $line1: OptionalString, $firstName: OptionalString, $lastName: OptionalString, $email: OptionalString, $phone: OptionalString) {
    addOrUpdateCartShipment(
        command: {
            storeId: "alkhbaz"
            userId: $userId
            cartId: $cartId
            shipment: {
                deliveryAddress: {
                    city: $city
                    countryName: $countryName
                    line1: $line1
                    firstName: $firstName
                    lastName: $lastName
                    email: $email
                    phone: $phone
                    countryCode: "EGY"
                    postalCode: "12511"
                    regionId: "701"
                    regionName: "اكتوبر"
                    outerId: "7015"
                }
                shipmentMethodCode: "ZoneRate"
            }
        }
    ) {
        id
        name
        itemsCount
        itemsQuantity
        isValid
        warnings {
            errorCode
            errorMessage
        }
        total {
            amount
        }
        subTotal {
            amount
        }
        shippingPrice {
            amount
        }
        shipments {
            id
        }
    }
}
''';