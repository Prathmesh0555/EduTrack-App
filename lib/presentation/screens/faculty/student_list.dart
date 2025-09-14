import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:edutrack_app/data/providers/user_provider.dart';
import 'package:edutrack_app/presentation/widgets/custom_card.dart';
import 'package:edutrack_app/presentation/widgets/loading_indicator.dart';

class StudentListScreen extends StatefulWidget {
  const StudentListScreen({super.key});

  @override
  State<StudentListScreen> createState() => _StudentListScreenState();
}

class _StudentListScreenState extends State<StudentListScreen> {
  final _searchController = TextEditingController();
  List<dynamic> _filteredStudents = [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final userProvider = Provider.of<UserProvider>(context, listen: false);
      userProvider.fetchAllStudents();
    });
  }

  void _filterStudents(String query) {
    final userProvider = Provider.of<UserProvider>(context, listen: false);

    if (query.isEmpty) {
      setState(() {
        _filteredStudents = userProvider.students;
      });
    } else {
      setState(() {
        _filteredStudents = userProvider.students.where((student) {
          return student.name.toLowerCase().contains(query.toLowerCase()) ||
              student.email.toLowerCase().contains(query.toLowerCase()) ||
              student.rollNo?.toLowerCase().contains(query.toLowerCase()) == true;
        }).toList();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);

    if (_filteredStudents.isEmpty && userProvider.students.isNotEmpty) {
      _filteredStudents = userProvider.students;
    }

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Student List',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _searchController,
            decoration: InputDecoration(
              labelText: 'Search Students',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onChanged: _filterStudents,
          ),
          const SizedBox(height: 16),
          if (userProvider.isLoading)
            const Expanded(child: LoadingIndicator())
          else
            Expanded(
              child: ListView.builder(
                itemCount: _filteredStudents.length,
                itemBuilder: (context, index) {
                  final student = _filteredStudents[index];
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
                      trailing: Text(
                        student.role.toUpperCase(),
                        style: TextStyle(
                          color: Theme.of(context).primaryColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}