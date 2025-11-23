import 'package:hive_flutter/hive_flutter.dart';
import '../models/user.dart';
import '../models/contact.dart';

class DbHelper {
  static final DbHelper _instance = DbHelper._internal();
  static Box? _usersBox;
  static Box? _contactsBox;

  factory DbHelper() => _instance;
  DbHelper._internal();

  static Future<void> init() async {
    await Hive.initFlutter();
    _usersBox = await Hive.openBox('users');
    _contactsBox = await Hive.openBox('contacts');
  }

  // ===== USER METHODS =====
  Future<String> insertUser(User user) async {
    final id = DateTime.now().millisecondsSinceEpoch.toString();
    final newUser = User(id: id, email: user.email, password: user.password);
    await _usersBox!.put(id, newUser.toMap());
    return id;
  }

  Future<User?> getUser(String email, String password) async {
    for (var key in _usersBox!.keys) {
      final map = Map<String, dynamic>.from(_usersBox!.get(key));
      if (map['email'] == email && map['password'] == password) {
        return User.fromMap(map);
      }
    }
    return null;
  }

  Future<bool> emailExists(String email) async {
    for (var key in _usersBox!.keys) {
      final map = Map<String, dynamic>.from(_usersBox!.get(key));
      if (map['email'] == email) {
        return true;
      }
    }
    return false;
  }

  // ===== CONTACT METHODS =====
  Future<String> insertContact(Contact contact) async {
    final id = DateTime.now().millisecondsSinceEpoch.toString();
    final newContact = Contact(
      id: id,
      nom: contact.nom,
      telephone: contact.telephone,
      email: contact.email,
      userId: contact.userId,
    );
    await _contactsBox!.put(id, newContact.toMap());
    return id;
  }

  Future<List<Contact>> getContacts(String userId) async {
    List<Contact> contacts = [];
    for (var key in _contactsBox!.keys) {
      final map = Map<String, dynamic>.from(_contactsBox!.get(key));
      if (map['userId'] == userId) {
        contacts.add(Contact.fromMap(map));
      }
    }
    return contacts;
  }

  Future<void> updateContact(Contact contact) async {
    await _contactsBox!.put(contact.id, contact.toMap());
  }

  Future<void> deleteContact(String id) async {
    await _contactsBox!.delete(id);
  }
}