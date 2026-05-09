import 'package:assignment4/models/employee_model.dart';
import 'package:assignment4/utils/my_snackbar.dart';
import 'package:flutter/material.dart';

class EmployeeView extends StatefulWidget {
  const EmployeeView({super.key});

  @override
  State<EmployeeView> createState() => _EmployeeViewState();
}

class _EmployeeViewState extends State<EmployeeView> {
  String gender = "Male";

  final _formKey = GlobalKey<FormState>();

  // Controllers
  final _idController = TextEditingController();
  final _nameController = TextEditingController();
  final _userController = TextEditingController();
  final _passController = TextEditingController();

  // Dropdown value
  String? _selectedDepartment;

  // Department list
  final List<String> _departments = [
    "IT",
    "HR",
    "Finance",
    "Marketing",
    "Sales",
  ];

  // Employee list
  List<EmployeeModel> _employees = [];

  @override
  void dispose() {
    _idController.dispose();
    _nameController.dispose();
    _userController.dispose();
    _passController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Employee Screen")),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Employee ID
                TextFormField(
                  controller: _idController,
                  decoration: InputDecoration(
                    labelText: 'Employee Id',
                    prefixIcon: const Icon(Icons.key),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (value) =>
                      value!.isEmpty ? "Enter Employee ID" : null,
                ),

                const SizedBox(height: 15),

                // Full Name
                TextFormField(
                  controller: _nameController,
                  decoration: InputDecoration(
                    labelText: 'Full Name',
                    prefixIcon: const Icon(Icons.person),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (value) =>
                      value!.isEmpty ? "Enter Full Name" : null,
                ),

                const SizedBox(height: 15),

                // Gender
                const Text("Gender"),
                Row(
                  children: [
                    Radio(
                      value: "Male",
                      groupValue: gender,
                      onChanged: (value) {
                        setState(() => gender = value.toString());
                      },
                    ),
                    const Text("Male"),

                    Radio(
                      value: "Female",
                      groupValue: gender,
                      onChanged: (value) {
                        setState(() => gender = value.toString());
                      },
                    ),
                    const Text("Female"),
                  ],
                ),

                const SizedBox(height: 15),

                // Department (DROPDOWN)
                DropdownButtonFormField<String>(
                  value: _selectedDepartment,
                  decoration: InputDecoration(
                    labelText: 'Department',
                    prefixIcon: const Icon(Icons.business),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  items: _departments.map((dept) {
                    return DropdownMenuItem(value: dept, child: Text(dept));
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedDepartment = value;
                    });
                  },
                  validator: (value) =>
                      value == null ? "Select Department" : null,
                ),

                const SizedBox(height: 15),

                // Username
                TextFormField(
                  controller: _userController,
                  decoration: InputDecoration(
                    labelText: 'Username',
                    prefixIcon: const Icon(Icons.account_circle),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (value) =>
                      value!.isEmpty ? "Enter Username" : null,
                ),

                const SizedBox(height: 15),

                // Password
                TextFormField(
                  controller: _passController,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    prefixIcon: const Icon(Icons.lock),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (value) =>
                      value!.isEmpty ? "Enter Password" : null,
                ),

                const SizedBox(height: 25),

                // SUBMIT BUTTON
                Center(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        EmployeeModel emp = EmployeeModel(
                          id: _idController.text,
                          name: _nameController.text,
                          gender: gender,
                          department: _selectedDepartment!,
                          username: _userController.text,
                          password: _passController.text,
                        );

                        setState(() {
                          _employees.add(emp);
                        });

                        _idController.clear();
                        _nameController.clear();
                        _userController.clear();
                        _passController.clear();
                        _selectedDepartment = null;

                        showMySnackBar(
                          context: context,
                          message: "Employee Added Successfully",
                        );
                      }
                    },
                    child: const Text("Submit"),
                  ),
                ),

                const SizedBox(height: 20),

                // LIST VIEW
                _employees.isEmpty
                    ? const Center(child: Text("No Employees Added"))
                    : ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: _employees.length,
                        itemBuilder: (context, index) {
                          final e = _employees[index];

                          return Card(
                            child: ListTile(
                              leading: CircleAvatar(
                                child: Text(e.name[0].toUpperCase()),
                              ),
                              title: Text(e.name),
                              subtitle: Text(
                                "${e.id} | ${e.department} | ${e.gender}",
                              ),
                              trailing: IconButton(
                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.red,
                                ),
                                onPressed: () {
                                  setState(() {
                                    _employees.removeAt(index);
                                  });

                                  showMySnackBar(
                                    context: context,
                                    message: "Employee Deleted Successfully",
                                    color: Colors.red,
                                  );
                                },
                              ),
                            ),
                          );
                        },
                      ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
