import 'package:flutter/material.dart';
import 'package:edutrack_app/core/utils/helpers.dart';

class AttendanceListTile extends StatelessWidget {
  final String subject;
  final DateTime date;
  final String status;
  final String className;
  final String division;
  final VoidCallback? onTap;

  const AttendanceListTile({
    super.key,
    required this.subject,
    required this.date,
    required this.status,
    required this.className,
    required this.division,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: Helpers.getStatusColor(status).withOpacity(0.1),
            shape: BoxShape.circle,
            border: Border.all(
              color: Helpers.getStatusColor(status),
              width: 2,
            ),
          ),
          child: Icon(
            status == 'Present' ? Icons.check : Icons.close,
            color: Helpers.getStatusColor(status),
          ),
        ),
        title: Text(
          subject,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(
              '${className} ${division}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 2),
            Text(
              Helpers.formatDate(date),
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
        trailing: Chip(
          label: Text(
            status,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
          backgroundColor: Helpers.getStatusColor(status),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        onTap: onTap,
      ),
    );
  }
}