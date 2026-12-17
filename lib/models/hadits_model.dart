
class Hadits {
  final int number;
  final String arab;
  final String translation;

  Hadits({
    required this.number,
    required this.arab,
    required this.translation,
  });

  // Mengubah data JSON menjadi objek Hadits
  factory Hadits.fromJson(Map<String, dynamic> json) {
    return Hadits(
      number: (json['number'] as num).toInt(),
      arab: json['arab'].toString(),
      translation: json['id'].toString(),
    );
  }

  // Mengubah objek Hadits menjadi data JSON
  Map<String, dynamic> toJson() {
    return {
      'number': number,
      'arab': arab,
      'id': translation,
    };
  }
}
