class Orange {
  final int id;
  final String name;
  final String description;
  final String location;
  final String details;
  final String healthBenefits;
  final String session;
  final String imagePath;

  Orange({
    required this.id,
    required this.name,
    required this.description,
    required this.location,
    required this.details,
    required this.healthBenefits,
    required this.session,
    required this.imagePath,
  });

  // Factory constructor to create Orange from JSON
  factory Orange.fromJson(Map<String, dynamic> json) {
    return Orange(
      id: json['id'] as int,
      name: json['name'] as String,
      description: json['description'] as String,
      location: json['location'] as String,
      details: json['details'] as String,
      healthBenefits: json['healthBenefits'] as String,
      session: json['session'] as String,
      imagePath: json['imagePath'] as String? ?? '',
    );
  }

  // Method to convert Orange to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'location': location,
      'details': details,
      'healthBenefits': healthBenefits,
      'session': session,
      'imagePath': imagePath,
    };
  }
}
