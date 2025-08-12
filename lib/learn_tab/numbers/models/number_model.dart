// Model representing a learning number
class NumberModel {
  final String number;       // The digit, e.g., "1"
  final String name;         // The word, e.g., "One"
  final String imageAsset;   // Path to the counting object image
  final String soundAsset;   // Path to the audio file

  NumberModel({
    required this.number,
    required this.name,
    required this.imageAsset,
    required this.soundAsset,
  });
}
