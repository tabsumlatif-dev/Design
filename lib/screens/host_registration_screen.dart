import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../theme/app_colors.dart';

class HostRegistrationScreen extends StatefulWidget {
  const HostRegistrationScreen({super.key});

  @override
  State<HostRegistrationScreen> createState() => _HostRegistrationScreenState();
}

class _HostRegistrationScreenState extends State<HostRegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  String? _selectedHostType;
  final _businessNameController = TextEditingController();
  File? _cnicFile;
  File? _foodLicenseFile;
  final List<File> _kitchenPhotos = [];

  Future<void> _pickFile(FileType type) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        if (type == FileType.cnic) {
          _cnicFile = File(pickedFile.path);
        } else if (type == FileType.foodLicense) {
          _foodLicenseFile = File(pickedFile.path);
        } else if (type == FileType.kitchenPhoto) {
          _kitchenPhotos.add(File(pickedFile.path));
        }
      });
    }
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      // Show verification pending dialog
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Verification Pending'),
          content: const Text(
            'Your registration has been submitted. We will review your documents and notify you once verification is complete.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.of(context).pop();
              },
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }
  }

  @override
  void dispose() {
    _businessNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Host Registration'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Become a Host',
                style: Theme.of(context).textTheme.displaySmall,
              ),
              const SizedBox(height: 8),
              Text(
                'Complete the form below to register as a host',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 32),
              // Host type
              Text(
                'Host Type',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                value: _selectedHostType,
                decoration: const InputDecoration(
                  hintText: 'Select host type',
                ),
                items: const [
                  DropdownMenuItem(value: 'restaurant', child: Text('Restaurant')),
                  DropdownMenuItem(value: 'home_chef', child: Text('Home Chef')),
                  DropdownMenuItem(value: 'private_place', child: Text('Private Place')),
                ],
                onChanged: (value) {
                  setState(() {
                    _selectedHostType = value;
                  });
                },
                validator: (value) {
                  if (value == null) {
                    return 'Please select a host type';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              // Business/Host name
              TextFormField(
                controller: _businessNameController,
                decoration: const InputDecoration(
                  labelText: 'Business or Host Name',
                  prefixIcon: Icon(Icons.business),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter business or host name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              // CNIC upload
              Text(
                'CNIC Upload',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              _buildFileUpload(
                'Upload CNIC',
                _cnicFile,
                () => _pickFile(FileType.cnic),
                Icons.badge,
              ),
              const SizedBox(height: 24),
              // Food license upload
              Text(
                'Food License Upload',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              _buildFileUpload(
                'Upload Food License',
                _foodLicenseFile,
                () => _pickFile(FileType.foodLicense),
                Icons.description,
              ),
              const SizedBox(height: 24),
              // Kitchen/Place photos
              Text(
                'Kitchen/Place Photos',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  ..._kitchenPhotos.map((file) => Stack(
                        children: [
                          Container(
                            width: 100,
                            height: 100,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              image: DecorationImage(
                                image: FileImage(file),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Positioned(
                            top: 4,
                            right: 4,
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  _kitchenPhotos.remove(file);
                                });
                              },
                              child: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: const BoxDecoration(
                                  color: AppColors.error,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.close,
                                  size: 16,
                                  color: AppColors.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      )),
                  GestureDetector(
                    onTap: () => _pickFile(FileType.kitchenPhoto),
                    child: Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        color: AppColors.warmBeige,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: AppColors.softOrange),
                      ),
                      child: const Icon(
                        Icons.add_photo_alternate,
                        color: AppColors.softOrange,
                        size: 32,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              // Submit button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _submit,
                  child: const Text('Submit for Verification'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFileUpload(
    String label,
    File? file,
    VoidCallback onTap,
    IconData icon,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: file != null ? AppColors.warmBeige : AppColors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: file != null ? AppColors.softOrange : AppColors.lightGray,
            width: file != null ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              file != null ? Icons.check_circle : icon,
              color: file != null ? AppColors.success : AppColors.mediumGray,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                file != null ? 'File uploaded' : label,
                style: TextStyle(
                  color: file != null ? AppColors.darkGray : AppColors.mediumGray,
                  fontWeight: file != null ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
            ),
            if (file != null)
              IconButton(
                icon: const Icon(Icons.close, size: 20),
                onPressed: () {
                  setState(() {
                    if (icon == Icons.badge) {
                      _cnicFile = null;
                    } else if (icon == Icons.description) {
                      _foodLicenseFile = null;
                    }
                  });
                },
              ),
          ],
        ),
      ),
    );
  }
}

enum FileType { cnic, foodLicense, kitchenPhoto }

