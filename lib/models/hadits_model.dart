class Hadits {
  final int number;
  final String arab;
  final String translation;

  Hadits({
    required this.number,
    required this.arab,
    required this.translation,
  });

  factory Hadits.fromJson(Map<String, dynamic> json) {
    return Hadits(
      number: json['number'],
      arab: json['arab'],
      translation: json['id'],
    );
  }
}