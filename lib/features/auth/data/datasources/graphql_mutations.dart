final String createUserMutation = r'''
mutation CreateUser($email: String!, $password: String!, $userName: String!) {
    createUser(
        command: {
            applicationUser: {
                email: $email
                password: $password
                userName: $userName
                userType: "Customer"
            }
        }
    ) {
        succeeded
        errors {
            code
            description
        }
    }
}
''';