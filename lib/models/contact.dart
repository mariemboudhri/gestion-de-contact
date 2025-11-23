class Contact {
  final String id;
  final String nom;
  final String telephone;
  final String email;
  final String userId;
  final String? photo; // Base64 encoded image

  Contact({
    required this.id,
    required this.nom,
    required this.telephone,
    required this.email,
    required this.userId,
    this.photo,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nom': nom,
      'telephone': telephone,
      'email': email,
      'userId': userId,
      'photo': photo,
    };
  }

  factory Contact.fromMap(Map<String, dynamic> map) {
    return Contact(
      id: map['id'],
      nom: map['nom'],
      telephone: map['telephone'],
      email: map['email'],
      userId: map['userId'],
      photo: map['photo'],
    );
  }
}