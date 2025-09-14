import 'package:edutrack_app/data/models/user_model.dart';

class Student extends User {
  final String rollNo;
  final String department;
  final int semester;
  final List<String> subjects;

  Student({
    required String id,
    required String name,
    required String email,
    required String role,
    required DateTime createdAt,
    required this.rollNo,
    this.department = 'Computer Science',
    this.semester = 1,
    this.subjects = const [],
  }) : super(
    id: id,
    name: name,
    email: email,
    role: role,
    createdAt: createdAt,
    rollNo: rollNo,
  );

  factory Student.fromJson(Map<String, dynamic> json) {
    return Student(
      id: json['_id'] ?? json['id'],
      name: json['name'],
      email: json['email'],
      role: json['role'],
      createdAt: DateTime.parse(json['createdAt']),
      rollNo: json['rollNo'],
      department: json['department'] ?? 'Computer Science',
      semester: json['semester'] ?? 1,
      subjects: List<String>.from(json['subjects'] ?? []),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      ...super.toJson(),
      'department': department,
      'semester': semester,
      'subjects': subjects,
    };
  }

  Student copyWith({
    String? id,
    String? name,
    String? email,
    String? role,
    DateTime? createdAt,
    String? rollNo,
    String? department,
    int? semester,
    List<String>? subjects,
  }) {
    return Student(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      role: role ?? this.role,
      createdAt: createdAt ?? this.createdAt,
      rollNo: rollNo ?? this.rollNo,
      department: department ?? this.department,
      semester: semester ?? this.semester,
      subjects: subjects ?? this.subjects,
    );
  }
}