/// Immutable prompt settings used when generating new tracks.
class PromptModel {
  const PromptModel({
    required this.text,
    required this.genreId,
    required this.tempo,
    required this.energy,
  });

  final String text;
  final String genreId;
  final double tempo;
  final double energy;

  PromptModel copyWith({
    String? text,
    String? genreId,
    double? tempo,
    double? energy,
  }) {
    return PromptModel(
      text: text ?? this.text,
      genreId: genreId ?? this.genreId,
      tempo: tempo ?? this.tempo,
      energy: energy ?? this.energy,
    );
  }
}
