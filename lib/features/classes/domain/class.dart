class Class {
  final String id;
  final String name;
  final String icon;
  final double decibelLevel;

  const Class({
    required this.id,
    required this.name,
    required this.icon,
    required this.decibelLevel,
  });

  Map<String, Object?> toMap() {
    return {
      'id': id,
      'name': name,
      'icon': icon,
      'decibelLevel': decibelLevel,
    };
  }

  factory Class.fromMap(Map<String, dynamic> map) {
    return Class(
      id: map['id'],
      name: map['name'],
      icon: map['icon'],
      decibelLevel: map['decibelLevel'],
    );
  }

  @override
  String toString() {
    return 'Class{id: $id, name: $name, icon: $icon, decibelLevel: $decibelLevel}';
  }
}
