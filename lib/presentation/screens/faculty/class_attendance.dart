import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:edutrack_app/data/providers/attendance_provider.dart';
import 'package:edutrack_app/presentation/widgets/custom_button.dart';
import 'package:edutrack_app/presentation/widgets/custom_card.dart';
import 'package:edutrack_app/presentation/widgets/loading_indicator.dart';

class ClassAttendanceScreen extends StatefulWidget {
  const ClassAttendanceScreen({super.key});

  @override
  State<ClassAttendanceScreen> createState() => _ClassAttendanceScreenState();
}

class _ClassAttendanceScreenState extends State<ClassAttendanceScreen> {
  final _classNameController = TextEditingController(text: '10th');
  final _divisionController = TextEditingController(text: 'A');
  final _dateController = TextEditingController();
  DateTime _selectedDate = DateTime.now();

  @override
  void initState() {
    super.initState();
    _dateController.text = _formatDate(_selectedDate);
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );

    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
        _dateController.text = _formatDate(_selectedDate);
      });
    }
  }

  Future<void> _fetchAttendance() async {
    final attendanceProvider = Provider.of<AttendanceProvider>(context, listen: false);

    await attendanceProvider.fetchClassAttendance(
      _classNameController.text,
      _divisionController.text,
      '${_selectedDate.year}-${_selectedDate.month.toString().padLeft(2, '0')}-${_selectedDate.day.toString().padLeft(2, '0')}',
    );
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
            'Class Attendance',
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
                        'Filter Attendance',
                        style: Theme.of(context).textTheme.titleLarge,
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
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _dateController,
                        decoration: InputDecoration(
                          labelText: 'Date',
                          suffixIcon: IconButton(
                            icon: const Icon(Icons.calendar_today),
                            onPressed: () => _selectDate(context),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        readOnly: true,
                      ),
                      const SizedBox(height: 24),
                      CustomButton(
                        onPressed: _fetchAttendance,
                        text: 'Fetch Attendance',
                        icon: Icons.search,
                        fullWidth: true,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                if (attendanceProvider.isLoading)
                  const LoadingIndicator()
                else if (attendanceProvider.classAttendance.isNotEmpty)
                  CustomCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Attendance for ${_classNameController.text} ${_divisionController.text} on ${_dateController.text}',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 16),
                        ...attendanceProvider.classAttendance.map((record) => ListTile(
                          title: Text(record.studentName),
                          subtitle: Text(record.subject),
                          trailing: Chip(
                            label: Text(
                              record.status,
                              style: const TextStyle(color: Colors.white),
                            ),
                            backgroundColor: record.status == 'Present'
                                ? Colors.green
                                : Colors.red,
                          ),
                        )),
                      ],
                    ),
                  )
                else if (attendanceProvider.classAttendance.isEmpty && !attendanceProvider.isLoading)
                    const CustomCard(
                      child: Center(
                        child: Text('No attendance records found for the selected criteria'),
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
    _classNameController.dispose();
    _divisionController.dispose();
    _dateController.dispose();
    super.dispose();
  }
}