import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/appModel.dart';

class AppService {

  static const String _apiKey = '18QBwoiRpbFgeYBSl3PxFHi2aoJjrt7lIindJfng';
  static const String _baseUrl = 'https://api.nasa.gov/planetary/apod';

  Future<AppModel> fetchApod(DateTime date) async {
    final formattedDate =
        '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

    final uri = Uri.parse('$_baseUrl?api_key=$_apiKey&date=$formattedDate');
    print('Api hit:$uri');
    final response = await http.get(uri);
    print('Api Response: $response');
    if (response.statusCode == 200) {
      print(response.statusCode);
      print(response.body);
      final json = jsonDecode(response.body) as Map<String, dynamic>;
      return AppModel.fromJson(json);
    } else {
      final error = jsonDecode(response.body);
      throw Exception(error['msg'] ?? 'Failed to fetch APOD');
    }
  }
}