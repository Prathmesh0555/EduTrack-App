import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:edutrack_app/data/providers/attendance_provider.dart';
import 'package:edutrack_app/presentation/widgets/attendance_list_tile.dart';
import 'package:edutrack_app/presentation/widgets/empty_state.dart';
import 'package:edutrack_app/presentation/widgets/loading_indicator.dart';
import 'package:edutrack_app/data/providers/auth_provider.dart';


class AttendanceHistoryScreen extends StatefulWidget {
  const AttendanceHistoryScreen({super.key});

  @override
  State<AttendanceHistoryScreen> createState() => _AttendanceHistoryScreenState();
}

class _AttendanceHistoryScreenState extends State<AttendanceHistoryScreen> {
  final _searchController = TextEditingController();
  String _filterSubject = '';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final attendanceProvider = Provider.of<AttendanceProvider>(context, listen: false);
      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      attendanceProvider.fetchStudentAttendance(authProvider.user!.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final attendanceProvider = Provider.of<AttendanceProvider>(context);

    // Filter attendance records based on search
    final filteredRecords = _filterSubject.isEmpty
        ? attendanceProvider.attendanceRecords
        : attendanceProvider.attendanceRecords
        .where((record) => record.subject.toLowerCase().contains(_filterSubject.toLowerCase()))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Attendance History'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextFormField(
              controller: _searchController,
              decoration: InputDecoration(
                labelText: 'Search by subject',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (value) {
                setState(() {
                  _filterSubject = value;
                });
              },
            ),
            const SizedBox(height: 16),
            if (attendanceProvider.isLoading)
              const Expanded(child: LoadingIndicator())
            else if (filteredRecords.isEmpty)
              Expanded(
                child: EmptyState(
                  title: _filterSubject.isEmpty
                      ? 'No attendance records'
                      : 'No matching records',
                  message: _filterSubject.isEmpty
                      ? 'Your attendance history will appear here.'
                      : 'No attendance records found for "$_filterSubject"',
                  icon: Icons.assignment,
                ),
              )
            else
              Expanded(
                child: ListView.builder(
                  itemCount: filteredRecords.length,
                  itemBuilder: (context, index) {
                    final record = filteredRecords[index];
                    return AttendanceListTile(
                      subject: record.subject,
                      date: record.date,
                      status: record.status,
                      className: record.className,
                      division: record.division,
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}