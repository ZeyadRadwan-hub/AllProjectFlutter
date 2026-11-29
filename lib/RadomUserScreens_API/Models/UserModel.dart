class UserModel {
  final String firstName;
  final String lastName;
  final String picture;
  final String email;
  final String city;
  final String country;

  UserModel({
    required this.firstName,
    required this.lastName,
    required this.picture,
    required this.email,
    required this.city,
    required this.country,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      firstName: json['name']['first'],
      lastName: json['name']['last'],
      picture: json['picture']['thumbnail'] ?? 'https://www.picturecorrect.com/wp-content/uploads/2015/09/take-picture.jpg',
      email: json['email'],
      city: json['location']['city'],
      country: json['location']['country'],
    );
  }
}
