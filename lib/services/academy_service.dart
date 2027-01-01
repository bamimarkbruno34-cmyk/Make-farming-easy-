import 'dart:convert';
import 'package:http/http.dart' as http;

class AcademyService {
  static const String feedUrl =
      'https://raw.githubusercontent.com/<your-user>/<your-repo>/main/assets/academy_v1.json';

  Future> fetchAcademyFeed() async {
    final response = await http
        .get(Uri.parse(feedUrl))
        .timeout(const Duration(seconds: 15));

    if (response.statusCode != 200) {
      throw Exception('Unable to load learning centre (${response.statusCode})');
    }

    return jsonDecode(response.body) as Map<String, dynamic>;
  }
}
