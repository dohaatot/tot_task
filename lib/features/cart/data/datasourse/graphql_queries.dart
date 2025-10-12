
final String fetchCartQuery = r'''
query Cart($userId: String) {
  cart(
    storeId: "alkhbaz"
    userId: $userId
    currencyCode: "EGP"
  ){
        id
        itemsCount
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