import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:edutrack_app/data/providers/user_provider.dart';
import 'package:edutrack_app/presentation/widgets/custom_card.dart';
import 'package:edutrack_app/presentation/widgets/empty_state.dart';
import 'package:edutrack_app/presentation/widgets/loading_indicator.dart';

class ManageStudentsScreen extends StatefulWidget {
  const ManageStudentsScreen({super.key});

  @override
  State<ManageStudentsScreen> createState() => _ManageStudentsScreenState();
}

class _ManageStudentsScreenState extends State<ManageStudentsScreen> {
  final _searchController = TextEditingController();
  String _filterQuery = '';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final userProvider = Provider.of<UserProvider>(context, listen: false);
      userProvider.fetchAllStudents();
    });
  }

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);

    // Filter students based on search
    final filteredStudents = _filterQuery.isEmpty
        ? userProvider.students
        : userProvider.students
        .where((student) =>
    student.name.toLowerCase().contains(_filterQuery.toLowerCase()) ||
        student.email.toLowerCase().contains(_filterQuery.toLowerCase()) ||
        student.rollNo?.toLowerCase().contains(_filterQuery.toLowerCase()) == true)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Students'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextFormField(
              controller: _searchController,
              decoration: InputDecoration(
                labelText: 'Search students',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (value) {
                setState(() {
                  _filterQuery = value;
                });
              },
            ),
            const SizedBox(height: 16),
            if (userProvider.isLoading)
              const Expanded(child: LoadingIndicator())
            else if (filteredStudents.isEmpty)
              Expanded(
                child: EmptyState(
                  title: _filterQuery.isEmpty
                      ? 'No students found'
                      : 'No matching students',
                  message: _filterQuery.isEmpty
                      ? 'Student list is empty.'
                      : 'No students found for "$_filterQuery"',
                  icon: Icons.people,
                ),
              )
            else
              Expanded(
                child: ListView.builder(
                  itemCount: filteredStudents.length,
                  itemBuilder: (context, index) {
                    final student = filteredStudents[index];
                    return CustomCard(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: ListTile(
                        leading: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Theme.of(context).primaryColor.withOpacity(0.1),
                          ),
                          child: Icon(
                            Icons.person,
                            color: Theme.of(context).primaryColor,
                          ),
                        ),
                        title: Text(student.name),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(student.email),
                            if (student.rollNo != null) Text('Roll No: ${student.rollNo}'),
                          ],
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.visibility),
                          onPressed: () {
                            // Navigate to student details
                          },
                        ),
                      ),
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