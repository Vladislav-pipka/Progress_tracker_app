// No longer using freezed to bypass build issues.
// This is a temporary workaround.

class User {
  final int id;
  final String email;
  final String firstName; // In our app, we'll call it firstName
  final String? lastName;

  User({
    required this.id,
    required this.email,
    required this.firstName,
    this.lastName,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      email: json['email'],
      // Djoser returns 'username', let's map it to our 'firstName'
      firstName: json['username'] ?? '', 
      lastName: json['last_name'], // Assuming last_name might not be returned by djoser by default
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      // When sending data back, djoser expects 'username'
      'username': firstName,
    };
  }
}