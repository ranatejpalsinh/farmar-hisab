/// Domain entity representing an authenticated user.
class User {
  const User({
    required this.id,
    required this.name,
    required this.mobile,
    required this.state,
    required this.city,
    required this.pincode,
  });

  final int id;
  final String name;
  final String mobile;
  final String state;
  final String city;
  final String pincode;
}
