class Class {
  final String id;
  final String name;
  final int icon;

  const Class({
    required this.id,
    required this.name,
    required this.icon,
  });

  Map<String, Object?> toMap() {
    return {
      'id': id,
      'name': name,
      'icon': icon,
    };
  }

  @override
  String toString() {
    return 'Class{id: $id, name: $name, icon: $icon}';
  }
}
