import 'package:project1/data/models/medicine_suggestion_response.dart';
import '../datasources/network/api_request.dart';

class MedicineSuggestionRepository {
  static Future<List<MedicineSuggestionResponse>> getSuggestions(
      String query) async {
    final request = APIRequest(
      path: '/medicine/get_medicines_substring',
      method: HTTPMethod.post,
      body: {'substring': query},
    );
    final response = await request.send();
    final List data = response.data as List;
    return data
        .map((json) => MedicineSuggestionResponse.fromJson(json))
        .toList();
  }
}
