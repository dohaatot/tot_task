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

final String requestRegistration = r'''
mutation RequestRegistration(
  $firstName: String!
  $lastName: String!
  $username: String!
  $email: String!
  $password: String!
  $phoneNumber: String
) {
  requestRegistration(
    command: {
      contact: { firstName: $firstName, lastName: $lastName, phoneNumber: $phoneNumber }
      account: {
        username: $username
        email: $email
        password: $password
      }
      storeId: "alkhbaz"
    }
  ) {
    result {
      succeeded
      errors {
        code
        description
        parameter
      }
      requireEmailVerification
    }
  }
}
''';
