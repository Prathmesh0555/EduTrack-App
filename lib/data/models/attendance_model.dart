class AttendanceRecord {
  final String id;
  final String studentId;
  final String studentName;
  final String subject;
  final String className;
  final String division;
  final DateTime date;
  final String status;
  final DateTime markedAt;

  AttendanceRecord({
    required this.id,
    required this.studentId,
    required this.studentName,
    required this.subject,
    required this.className,
    required this.division,
    required this.date,
    required this.status,
    required this.markedAt,
  });

  factory AttendanceRecord.fromJson(Map<String, dynamic> json) {
    return AttendanceRecord(
      id: json['_id'] ?? json['id'],
      studentId: json['studentId'],
      studentName: json['studentName'],
      subject: json['subject'],
      className: json['class'],
      division: json['division'],
      date: DateTime.parse(json['date']),
      status: json['status'],
      markedAt: DateTime.parse(json['markedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'studentId': studentId,
      'studentName': studentName,
      'subject': subject,
      'class': className,
      'division': division,
      'date': date.toIso8601String(),
      'status': status,
      'markedAt': markedAt.toIso8601String(),
    };
  }
}