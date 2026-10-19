import 'package:flutter/material.dart';
import '../models/hadits_model.dart';
import '../services/api_service.dart';
import 'detail_screen.dart';

class ListScreen extends StatelessWidget {
  final String query;

  const ListScreen({Key? key, this.query = 'makan'}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final ApiService apiService = ApiService();

    return Scaffold(
      appBar: AppBar(
        title: Text('Daftar Hadits: "$query"'),
        backgroundColor: Colors.teal,
      ),
      body: FutureBuilder<List<Hadits>>(
        future: apiService.fetchHadits(query: query),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(
              child: Text(
                'Terjadi Kesalahan:\n${snapshot.error}',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.red),
              ),
            );
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text('Tidak ada hadits yang ditemukan.'),
            );
          }

          final listHadits = snapshot.data!;

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: listHadits.length,
            itemBuilder: (context, index) {
              final hadits = listHadits[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 2,
                child: ListTile(
                  contentPadding: const EdgeInsets.all(16),
                  title: Text(
                    hadits.arab,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.right,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Traditional Arabic',
                    ),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text(
                      'No. ${hadits.number}: ${hadits.translation}',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailScreen(hadits: hadits),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}