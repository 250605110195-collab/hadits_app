import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/hadits_model.dart';

class ApiService {
  // Fungsi ini akan mengambil data hadits. Anda bisa mengganti parameter 'query' nanti.
  Future<List<Hadits>> fetchHadits({String query = 'makan'}) async {
    final url = Uri.parse('https://hadith-api-go.vercel.app/api/v1/hadis?page=1&limit=10&q=$query');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonResponse = json.decode(response.body);
        final List<dynamic> data = jsonResponse['data'];

        // Mengubah data JSON menjadi List<Hadits>
        return data.map((json) => Hadits.fromJson(json)).toList();
      } else {
        throw Exception('Gagal memuat data. Status code: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Terjadi kesalahan jaringan: $e');
    }
  }
}