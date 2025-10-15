final String updateMemberAddresses = r'''
mutation UpdateMemberAddresses($memberId: String!, $city: String!, $countryName: String, $line1: String!) {
    updateMemberAddresses(
        command: {
            memberId: $memberId
            addresses: {
                city:$city
                countryCode: "EGP"
                countryName: $countryName
                line1: $line1
                postalCode: "12511"
            }
        }
    ) {
        id
        outerId
        memberType
        name
        status
        phones
        emails
        groups
        seoObjectType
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
 
''';