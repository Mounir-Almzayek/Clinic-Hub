import '../datasources/network/api_request.dart';
import '../models/medicine_suggestion_response.dart';

class MedicineAddRepository {
  static Future<MedicineSuggestionResponse> addMedicine(String name) async {
    final request = APIRequest(
      path: '/medicine/add_medicine_db',
      method: HTTPMethod.post,
      body: {'medicine_name': name},
    );
    final response = await request.send();
    return MedicineSuggestionResponse.fromJson(response.data);
  }
}
