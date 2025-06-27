import '../datasources/network/api_request.dart';

class MedicineAddRepository {
  static Future<void> addMedicine(String name) async {
    final request = APIRequest(
      path: '/medicines/add',
      method: HTTPMethod.post,
      body: {'name': name},
    );
    await request.send();
  }
}
