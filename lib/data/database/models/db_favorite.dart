class DBFavoritePokemon {
  final int id;
  final int pokemonId;
  final String name;
  final String spriteUrl;
  final String types;
  final double weight;
  final double height;
  final DateTime savedAt;

  const DBFavoritePokemon({
    required this.id,
    required this.pokemonId,
    required this.name,
    required this.spriteUrl,
    required this.types,
    required this.weight,
    required this.height,
    required this.savedAt,
  });

  DBFavoritePokemon copyWith({
    int? id,
    int? pokemonId,
    String? name,
    String? spriteUrl,
    String? types,
    double? weight,
    double? height,
    DateTime? savedAt,
  }) {
    return DBFavoritePokemon(
      id: id ?? this.id,
      pokemonId: pokemonId ?? this.pokemonId,
      name: name ?? this.name,
      spriteUrl: spriteUrl ?? this.spriteUrl,
      types: types ?? this.types,
      weight: weight ?? this.weight,
      height: height ?? this.height,
      savedAt: savedAt ?? this.savedAt,
    );
  }
}
