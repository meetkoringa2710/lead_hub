import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class BusinessProfileScreen extends StatefulWidget {
  const BusinessProfileScreen({super.key});

  @override
  State<BusinessProfileScreen> createState() =>
      _BusinessProfileScreenState();
}

class _BusinessProfileScreenState
    extends State<BusinessProfileScreen> {

  final _formKey = GlobalKey<FormState>();

  final TextEditingController businessNameController =
  TextEditingController();
  final TextEditingController ownerNameController =
  TextEditingController();
  final TextEditingController cityController =
  TextEditingController();
  final TextEditingController contactController =
  TextEditingController();
  final TextEditingController emailController =
  TextEditingController();
  final TextEditingController descriptionController =
  TextEditingController();

  String selectedCategory = "IT Services";
  File? _logoImage;

  final List<String> categories = [
    "IT Services",
    "Marketing",
    "Construction",
    "Retail",
    "Finance",
  ];

  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage() async {
    try {
      final XFile? pickedFile =
      await _picker.pickImage(source: ImageSource.gallery);

      if (pickedFile != null) {
        setState(() {
          _logoImage = File(pickedFile.path);
        });
      }
    } catch (e) {
      debugPrint("Image Picker Error: $e");
    }
  }

  void _saveProfile() {
    if (_formKey.currentState!.validate()) {

      Navigator.pop(context, {
        "name": businessNameController.text.trim(),
        "owner": ownerNameController.text.trim(),
        "category": selectedCategory,
        "city": cityController.text.trim(),
        "contact": contactController.text.trim(),
        "email": emailController.text.trim(),
        "description": descriptionController.text.trim(),
        "logo": _logoImage,
        "leads": 0,
        "newRequests": 0,
      });
    }
  }

  @override
  void dispose() {
    businessNameController.dispose();
    ownerNameController.dispose();
    cityController.dispose();
    contactController.dispose();
    emailController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Add Business Profile"),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF1565C0),
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const Text(
                "Business Details",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1565C0),
                ),
              ),

              const SizedBox(height: 20),

              // 🔹 Logo Picker
              Center(
                child: GestureDetector(
                  onTap: _pickImage,
                  child: CircleAvatar(
                    radius: 50,
                    backgroundColor: const Color(0xFFE3F2FD),
                    backgroundImage:
                    _logoImage != null
                        ? FileImage(_logoImage!)
                        : null,
                    child: _logoImage == null
                        ? const Icon(Icons.camera_alt,
                        size: 40,
                        color: Color(0xFF1565C0))
                        : null,
                  ),
                ),
              ),

              const SizedBox(height: 25),

              _buildTextField(businessNameController, "Business Name"),
              const SizedBox(height: 15),

              _buildTextField(ownerNameController, "Owner Name"),
              const SizedBox(height: 15),

              DropdownButtonFormField<String>(
                value: selectedCategory,
                items: categories
                    .map((cat) => DropdownMenuItem<String>(
                  value: cat,
                  child: Text(cat),
                ))
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      selectedCategory = value;
                    });
                  }
                },
                decoration: _inputDecoration("Category"),
              ),

              const SizedBox(height: 15),

              _buildTextField(cityController, "City"),
              const SizedBox(height: 15),

              _buildTextField(contactController, "Contact Number",
                  keyboardType: TextInputType.phone),
              const SizedBox(height: 15),

              _buildTextField(emailController, "Email",
                  keyboardType: TextInputType.emailAddress),
              const SizedBox(height: 15),

              _buildTextField(descriptionController, "Description",
                  maxLines: 3),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: _saveProfile,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1565C0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    "Save",
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller,
      String label,
      {TextInputType keyboardType = TextInputType.text,
        int maxLines = 1}) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      validator: (value) =>
      value == null || value.isEmpty ? "Enter $label" : null,
      decoration: _inputDecoration(label),
    );
  }

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: Colors.grey.shade100,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide.none,
      ),
    );
  }
}