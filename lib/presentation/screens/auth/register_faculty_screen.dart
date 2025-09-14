import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:edutrack_app/presentation/widgets/custom_button.dart';
import 'package:edutrack_app/presentation/widgets/custom_textfield.dart';
import 'package:edutrack_app/data/providers/auth_provider.dart';
import 'package:edutrack_app/presentation/widgets/face_camera.dart';

class RegisterFacultyScreen extends StatefulWidget {
  const RegisterFacultyScreen({super.key});

  @override
  State<RegisterFacultyScreen> createState() => _RegisterFacultyScreenState();
}

class _RegisterFacultyScreenState extends State<RegisterFacultyScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _employeeIdController = TextEditingController();

  String? _faceImage;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  Future<void> _captureFace() async {
    final image = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => FaceCamera(
          onImageCaptured: (image) => Navigator.pop(context, image),
          instructionText: 'Position your face for registration',
        ),
      ),
    );

    if (image != null) {
      setState(() {
        _faceImage = image;
      });
    }
  }

  Future<void> _register() async {
    if (_formKey.currentState!.validate() && _faceImage != null) {
      final authProvider = Provider.of<AuthProvider>(context, listen: false);

      try {
        await authProvider.registerFaculty(
          name: _nameController.text.trim(),
          email: _emailController.text.trim(),
          password: _passwordController.text,
          employeeId: _employeeIdController.text.trim(),
          faceImage: _faceImage!,
        );

        // Navigation will be handled by the auth state change
      } catch (e) {
        // Error is handled by the provider
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Faculty Registration'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),
                Text(
                  'Create Faculty Account',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 24),
                CustomTextField(
                  controller: _nameController,
                  labelText: 'Full Name',
                  prefixIcon: Icon(Icons.person),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your name';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                CustomTextField(
                  controller: _emailController,
                  labelText: 'Email Address',
                  prefixIcon: Icon(Icons.email),
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your email';
                    }
                    if (!value.contains('@')) {
                      return 'Please enter a valid email';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                CustomTextField(
                  controller: _employeeIdController,
                  labelText: 'Employee ID',
                  prefixIcon: Icon(Icons.badge),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your employee ID';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                CustomTextField(
                  controller: _passwordController,
                  labelText: 'Password',
                  prefixIcon: Icon(Icons.lock),
                  obscureText: _obscurePassword,
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscurePassword ? Icons.visibility : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscurePassword = !_obscurePassword;
                      });
                    },
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a password';
                    }
                    if (value.length < 6) {
                      return 'Password must be at least 6 characters';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                CustomTextField(
                  controller: _confirmPasswordController,
                  labelText: 'Confirm Password',
                  prefixIcon: Icon(Icons.lock),
                  obscureText: _obscureConfirmPassword,
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscureConfirmPassword ? Icons.visibility : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscureConfirmPassword = !_obscureConfirmPassword;
                      });
                    },
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please confirm your password';
                    }
                    if (value != _passwordController.text) {
                      return 'Passwords do not match';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: CustomButton(
                        onPressed: _captureFace,
                        text: _faceImage == null ? 'Capture Face' : 'Recapture Face',
                        variant: ButtonVariant.outlined,
                        icon: Icons.camera_alt,
                      ),
                    ),
                    const SizedBox(width: 16),
                    if (_faceImage != null)
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          color: Colors.green.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.green),
                        ),
                        child: const Icon(Icons.check, color: Colors.green),
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                if (_faceImage == null)
                  Text(
                    'Face capture is required for authentication',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Colors.grey[600],
                    ),
                  ),
                const SizedBox(height: 32),
                if (authProvider.error != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: Text(
                      authProvider.error!,
                      style: const TextStyle(color: Colors.red),
                    ),
                  ),
                CustomButton(
                  onPressed: authProvider.isLoading ? null : _register,
                  text: authProvider.isLoading ? 'Creating Account...' : 'Create Account',
                  fullWidth: true,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _employeeIdController.dispose();
    super.dispose();
  }
}