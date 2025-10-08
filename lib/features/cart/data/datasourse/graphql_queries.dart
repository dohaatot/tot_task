
final String fetchCartQuery = r'''
query Cart($userId: String) {
  cart(
    storeId: "alkhbaz"
    userId: $userId
    currencyCode: "EGP"
  ) {
    id
    status
    itemsCount
    itemsQuantity
    items {
            product {
                id
                productType
                name
                imgSrc
                inWishlist
                price {
                    actual {
                        amount
                        }
                }
            }
        }
  }
}
''';