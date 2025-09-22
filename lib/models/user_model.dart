class User {
  final String? name;
  final String? email;
  final String? phoneNumber;
  final String? password;
  final String? firstName;
  final String? lastName;
  final String? gender;
  final String? dateOfBirth;
  final String? nationality;
  final String? passportNumber;

  User({
    this.name,
    this.email,
    this.phoneNumber,
    this.password,
    this.firstName,
    this.lastName,
    this.gender,
    this.dateOfBirth,
    this.nationality,
    this.passportNumber,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      name: json['name'],
      email: json['email'],
      phoneNumber: json['phone_number'] ?? json['phone'],
      password: json['password'],
      firstName: json['first_name'],
      lastName: json['last_name'],
      gender: json['gender'],
      dateOfBirth: json['date_of_birth'],
      nationality: json['nationality'],
      passportNumber: json['passport_number'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'phone_number': phoneNumber,
      'password': password,
      'first_name': firstName,
      'last_name': lastName,
      'gender': gender,
      'date_of_birth': dateOfBirth,
      'nationality': nationality,
      'passport_number': passportNumber,
    };
  }
}
