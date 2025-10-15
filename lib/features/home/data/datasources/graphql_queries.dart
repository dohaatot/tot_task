final String getCategoriesQuery = '''
query GetCategories(\$after: String, \$sort: String) {
    categories(storeId: "alkhbaz", first: 10, after: \$after, sort: \$sort) {
     pageInfo {
            endCursor
        }
        items {
            id
            imgSrc
            code
            name
            outline
            path
            hasParent
        }
    }
}

''';
final String getProductsQuery = '''
query GetProducts(\$after: String, \$sort: String) {
    products(storeId: "alkhbaz", first: 10, after: \$after, sort: \$sort) {
     pageInfo {
            endCursor
        }
        items {
            id
            code
            catalogId
            productType
            minQuantity
            maxQuantity
            outline
            name
            imgSrc
            outerId
            brandName
            hasVariations
            inWishlist
            slug
            prices {
                actual {
                    amount
                }
            }
        }
    }
}

''';

final String getMe = r'''
query Me {
    me {
        email
        id
        memberId
        storeId
        userName
        userType
        contact {
            id
            emails
            phones
            lastName
            firstName
            addresses {
                items {
                    id
                    key
                    isDefault
                    city
                    countryName
                    email
                    firstName
                    lastName
                    line1
                    phone
                }
            }
        }
    }
}
''';
