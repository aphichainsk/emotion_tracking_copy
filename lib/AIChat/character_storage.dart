import 'package:cloud_firestore/cloud_firestore.dart';
import 'characterModel.dart';

class CharacterStorage {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final String userId;

  CharacterStorage({required this.userId});

  Future<List<CharacterModel>> getCustomCharacters() async {
    final snapshot = await _db
        .collection('users')
        .doc(userId)
        .collection('custom_characters')
        .get();

    return snapshot.docs
        .map((doc) => CharacterModel.fromJson(doc.data()))
        .toList();
  }

  Future<void> saveCharacter(CharacterModel character) async {
    await _db
        .collection('users')
        .doc(userId)
        .collection('custom_characters')
        .doc(character.name)
        .set(character.toJson());
  }

  Future<void> deleteCharacter(String name) async {
    await _db
        .collection('users')
        .doc(userId)
        .collection('custom_characters')
        .doc(name)
        .delete();
  }
}
