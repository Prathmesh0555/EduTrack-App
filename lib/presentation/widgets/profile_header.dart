import 'package:flutter/material.dart';
import 'package:edutrack_app/data/models/user_model.dart';

class ProfileHeader extends StatelessWidget {
  final User user;
  final double size;
  final bool showDetails;

  const ProfileHeader({
    super.key,
    required this.user,
    this.size = 120,
    this.showDetails = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Theme.of(context).primaryColor.withOpacity(0.1),
            border: Border.all(
              color: Theme.of(context).primaryColor,
              width: 3,
            ),
          ),
          child: Icon(
            Icons.person,
            size: size * 0.5,
            color: Theme.of(context).primaryColor,
          ),
        ),
        if (showDetails) ...[
          const SizedBox(height: 16),
          Text(
            user.name,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            user.email,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: Colors.grey[600],
            ),
            textAlign: TextAlign.center,
          ),
          if (user.rollNo != null) ...[
            const SizedBox(height: 8),
            Text(
              'Roll No: ${user.rollNo}',
              style: Theme.of(context).textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
          ],
          if (user.employeeId != null) ...[
            const SizedBox(height: 8),
            Text(
              'Employee ID: ${user.employeeId}',
              style: Theme.of(context).textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
          ],
          const SizedBox(height: 8),
          Chip(
            label: Text(
              user.role.toUpperCase(),
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            backgroundColor: Theme.of(context).primaryColor,
          ),
        ],
      ],
    );
  }
}