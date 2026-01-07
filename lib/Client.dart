class Client {
  final String email; // key
  String fullName;
  final String password;
  String imageUrl;
  final List<Client> clientsList = [];

  Client({
    required this.email,
    required this.fullName,
    required this.password,
    required this.imageUrl,
  });
}
