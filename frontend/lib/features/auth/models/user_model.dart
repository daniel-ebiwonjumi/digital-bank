class User {

            const User({
                required this.id,
                    required this.firstName,
                        required this.lastName,
                          });

                            factory User.fromJson(Map<String, dynamic> json) {
                                return User(
                                      id: json['id'] as String,
                                            firstName: json['firstName'] as String,
                                                  lastName: json['lastName'] as String,
                                                      );
                                                        }
      final String id;
        final String firstName;
          final String lastName;
                                                        }
