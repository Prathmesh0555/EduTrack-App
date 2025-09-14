class User {
  final String id;
  final String name;
  final String email;
  final String role;
  final String? rollNo;
  final String? employeeId;
  final DateTime createdAt;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    this.rollNo,
    this.employeeId,
    required this.createdAt,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['_id'] ?? json['id'],
      name: json['name'],
      email: json['email'],
      role: json['role'],
      rollNo: json['rollNo'],
      employeeId: json['employeeId'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'role': role,
      'rollNo': rollNo,
      'employeeId': employeeId,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}