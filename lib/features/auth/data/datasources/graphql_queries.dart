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
