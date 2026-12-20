class PersonProfile {
  const PersonProfile({
    required this.id,
    required this.name,
    required this.birthDate,
    required this.reminderEnabled,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String name;
  final DateTime birthDate;
  final bool reminderEnabled;
  final DateTime createdAt;
  final DateTime updatedAt;

  PersonProfile copyWith({
    String? id,
    String? name,
    DateTime? birthDate,
    bool? reminderEnabled,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return PersonProfile(
      id: id ?? this.id,
      name: name ?? this.name,
      birthDate: birthDate ?? this.birthDate,
      reminderEnabled: reminderEnabled ?? this.reminderEnabled,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'birthDate': birthDate.toIso8601String(),
      'reminderEnabled': reminderEnabled,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory PersonProfile.fromMap(Map<dynamic, dynamic> map) {
    return PersonProfile(
      id: map['id'] as String,
      name: map['name'] as String? ?? '',
      birthDate: DateTime.parse(map['birthDate'] as String),
      reminderEnabled: map['reminderEnabled'] as bool? ?? false,
      createdAt: DateTime.parse(map['createdAt'] as String),
      updatedAt: DateTime.parse(map['updatedAt'] as String),
    );
  }
}
