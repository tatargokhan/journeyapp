import 'package:cloud_firestore/cloud_firestore.dart';

class DataService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // İller ve ilçeler verilerini çekip liste haline getiriyoruz
  Future<List<Map<String, dynamic>>> getCities() async {
    try {
      QuerySnapshot snapshot = await _firestore.collection('provinces').get();
      return snapshot.docs.map((doc) {
        return {
          'name': doc['name'],
          'plate_number': doc['plate_number'],
          'image_path': doc['image_path'],
        };
      }).toList();
    } catch (e) {
      print("Veri çekme hatası: $e");
      return [];
    }
  }
}
