
final String fetchCartQuery = r'''
query Cart($userId: String) {
  cart(
    storeId: "alkhbaz"
    userId: $userId
    currencyCode: "EGP"
  ){
        id
        itemsCount
        subTotal {
            amount
        }
        shippingPrice {
            amount
        }
        shipments {
            id
            deliveryAddress {
                id
                line1
            }
        }
        items {
            id
            imageUrl
            name
            quantity
            listPrice {
                amount
            }
        }
    }

}
''';