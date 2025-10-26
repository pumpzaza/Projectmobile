class Alloy {
  int? id;
  String name;
  String composition;
  double meltingPoint;
  double conductivity;
  double hardness;

  Alloy({
    this.id,
    required this.name,
    required this.composition,
    required this.meltingPoint,
    required this.conductivity,
    required this.hardness,
  });

  factory Alloy.fromMap(Map<String, dynamic> map) => Alloy(
        id: map['id'] as int?,
        name: map['name'],
        composition: map['composition'],
        meltingPoint: (map['meltingPoint'] as num).toDouble(),
        conductivity: (map['conductivity'] as num).toDouble(),
        hardness: (map['hardness'] as num).toDouble(),
      );

  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{
      'name': name,
      'composition': composition,
      'meltingPoint': meltingPoint,
      'conductivity': conductivity,
      'hardness': hardness,
    };
    if (id != null) map['id'] = id;
    return map;
  }
}
