final String createOrder = r'''
mutation CreateOrderFromCart($cartId: String) {
    createOrderFromCart(command: { cartId: $cartId }) {
        id
        operationType
        parentOperationId
        number
        isApproved
        status
        customerId
        customerName
        employeeId
        employeeName
    }
}
''';
