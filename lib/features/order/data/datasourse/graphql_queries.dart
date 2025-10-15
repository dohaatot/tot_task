final String fetchOrdersQuery = r'''
query Orders($userId: String) {
    orders(userId: $userId) {
        totalCount
        items {
            id
            operationType
            number
            isApproved
            status
            isCancelled
            cancelledDate
            cancelReason
            objectType
            customerId
            customerName
            shoppingCartId
            isPrototype
            createdDate
            createdBy
            coupons
            total {
                amount
            }
            shippingTotal {
                amount
            }
            addresses {
                id
                line1
            } 
            dynamicProperties {
                name
                value
                dictionaryItem {
                    name
                }
            }
        }
    }
}

''';
