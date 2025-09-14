import 'package:edutrack_app/data/models/user_model.dart';

class Faculty extends User {
  final String employeeId;
  final String department;
  final List<String> subjects;
  final List<String> classes;

  Faculty({
    required String id,
    required String name,
    required String email,
    required String role,
    required DateTime createdAt,
    required this.employeeId,
    this.department = 'Computer Science',
    this.subjects = const [],
    this.classes = const [],
  }) : super(
    id: id,
    name: name,
    email: email,
    role: role,
    createdAt: createdAt,
    employeeId: employeeId,
  );

  factory Faculty.fromJson(Map<String, dynamic> json) {
    return Faculty(
      id: json['_id'] ?? json['id'],
      name: json['name'],
      email: json['email'],
      role: json['role'],
      createdAt: DateTime.parse(json['createdAt']),
      employeeId: json['employeeId'],
      department: json['department'] ?? 'Computer Science',
      subjects: List<String>.from(json['subjects'] ?? []),
      classes: List<String>.from(json['classes'] ?? []),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      ...super.toJson(),
      'department': department,
      'subjects': subjects,
      'classes': classes,
    };
  }

  Faculty copyWith({
    String? id,
    String? name,
    String? email,
    String? role,
    DateTime? createdAt,
    String? employeeId,
    String? department,
    List<String>? subjects,
    List<String>? classes,
  }) {
    return Faculty(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      role: role ?? this.role,
      createdAt: createdAt ?? this.createdAt,
      employeeId: employeeId ?? this.employeeId,
      department: department ?? this.department,
      subjects: subjects ?? this.subjects,
      classes: classes ?? this.classes,
    );
  }
}