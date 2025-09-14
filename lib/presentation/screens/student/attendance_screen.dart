import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:edutrack_app/data/providers/attendance_provider.dart';
import 'package:edutrack_app/presentation/widgets/custom_button.dart';
import 'package:edutrack_app/presentation/widgets/custom_card.dart';
import 'package:edutrack_app/presentation/widgets/loading_indicator.dart';
import 'package:edutrack_app/presentation/widgets/face_camera.dart';

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({super.key});

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  final _subjectController = TextEditingController();
  final _classNameController = TextEditingController();
  final _divisionController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Set default values
    _classNameController.text = '10th';
    _divisionController.text = 'A';
  }

  Future<void> _markAttendance() async {
    final attendanceProvider = Provider.of<AttendanceProvider>(context, listen: false);

    if (_subjectController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter subject name')),
      );
      return;
    }

    try {
      final image = await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => FaceCamera(
            onImageCaptured: (image) => Navigator.pop(context, image),
            instructionText: 'Position your face for attendance',
          ),
        ),
      );

      if (image != null) {
        await attendanceProvider.markAttendance(
          image,
          _subjectController.text,
          _classNameController.text,
          _divisionController.text,
        );

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Attendance marked successfully')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: ${e.toString()}')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final attendanceProvider = Provider.of<AttendanceProvider>(context);

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Mark Attendance',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView(
              children: [
                CustomCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Attendance Form',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _subjectController,
                        decoration: InputDecoration(
                          labelText: 'Subject',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _classNameController,
                              decoration: InputDecoration(
                                labelText: 'Class',
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: TextFormField(
                              controller: _divisionController,
                              decoration: InputDecoration(
                                labelText: 'Division',
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      CustomButton(
                        onPressed: _markAttendance,
                        text: 'Mark Attendance with Face',
                        icon: Icons.camera_alt,
                        fullWidth: true,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                CustomCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Recent Attendance',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 16),
                      if (attendanceProvider.isLoading)
                        const LoadingIndicator()
                      else if (attendanceProvider.attendanceRecords.isEmpty)
                        const Text('No attendance records found')
                      else
                        ...attendanceProvider.attendanceRecords
                            .take(10)
                            .map((record) => ListTile(
                          title: Text(record.subject),
                          subtitle: Text(
                            '${record.date.day}/${record.date.month}/${record.date.year} - ${record.className} ${record.division}',
                          ),
                          trailing: Chip(
                            label: Text(
                              record.status,
                              style: const TextStyle(color: Colors.white),
                            ),
                            backgroundColor: record.status == 'Present'
                                ? Colors.green
                                : Colors.red,
                          ),
                        ))
                            .toList(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _subjectController.dispose();
    _classNameController.dispose();
    _divisionController.dispose();
    super.dispose();
  }
}