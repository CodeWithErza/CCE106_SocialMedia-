import 'package:flutter/material.dart';
import 'package:social_media/services/auth_service.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController changePasswordController = TextEditingController();
  final TextEditingController genderController = TextEditingController();
  final TextEditingController civilStatusController = TextEditingController();
  final TextEditingController birthDateController = TextEditingController();
  final AuthService _authService = AuthService();

  String errorMessage = '';
  bool isError = false;

  @override
  void dispose() {
    nameController.dispose();
    usernameController.dispose();
    passwordController.dispose();
    changePasswordController.dispose();
    genderController.dispose();
    civilStatusController.dispose();
    birthDateController.dispose();
    super.dispose();
  }

  void checkRegister() {
    final name = nameController.text.trim();
    final username = usernameController.text.trim();
    final password = passwordController.text;
    final confirmPassword = changePasswordController.text;
    final gender = genderController.text.trim();
    final civilStatus = civilStatusController.text.trim();
    final birthDate = birthDateController.text.trim();

    String? newError;

    if (name.isEmpty) {
      newError = 'Please input your name!';
    } else if (username.isEmpty) {
      newError = 'Please input your username!';
    } else if (password.isEmpty) {
      newError = 'Please input your password!';
    } else if (confirmPassword.isEmpty) {
      newError = 'Please re-enter your password!';
    } else if (password != confirmPassword) {
      newError = 'Passwords do not match!';
    } else if (gender.isEmpty) {
      newError = 'Please input your gender!';
    } else if (civilStatus.isEmpty) {
      newError = 'Please input your civil status!';
    } else if (birthDate.isEmpty) {
      newError = 'Please input your birth date!';
    }

    if (newError != null) {
      setState(() {
        errorMessage = newError!;
        isError = true;
      });
      return;
    }

    final registrationError = _authService.register(
      name: name,
      username: username,
      password: password,
      gender: gender,
      civilStatus: civilStatus,
      birthDate: birthDate,
    );

    if (registrationError != null) {
      setState(() {
        errorMessage = registrationError;
        isError = true;
      });
      return;
    }

    setState(() {
      isError = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Account created! Please sign in.')),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back, color: Colors.white),
        ),
        backgroundColor: Theme.of(context).colorScheme.primary,
        title: const Text('Create Account', style: TextStyle(color: Colors.white)),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(25.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 10),
              Text(
                'Social Media',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w700,
                  color: Theme.of(context).colorScheme.primary,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Register',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(height: 15),
              // Name Field
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: 'Full Name',
                  prefixIcon: Icon(Icons.person_outline, color: Colors.grey[600]),
                  floatingLabelStyle: TextStyle(color: Theme.of(context).colorScheme.primary),
                ),
              ),
              const SizedBox(height: 20),
              
              // Username Field
              TextField(
                controller: usernameController,
                decoration: InputDecoration(
                  labelText: 'Username',
                  prefixIcon: Icon(Icons.person_outline, color: Colors.grey[600]),
                  floatingLabelStyle: TextStyle(color: Theme.of(context).colorScheme.primary),
                ),
              ),
              const SizedBox(height: 20),
              
              // Password Field
              TextField(
                controller: passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: 'Password',
                  prefixIcon: Icon(Icons.lock_outline, color: Colors.grey[600]),
                  floatingLabelStyle: TextStyle(color: Theme.of(context).colorScheme.primary),
                ),
              ),
              const SizedBox(height: 20),
              
              // Confirm Password Field
              TextField(
                controller: changePasswordController,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: 'Confirm Password',
                  prefixIcon: Icon(Icons.lock_outline, color: Colors.grey[600]),
                  floatingLabelStyle: TextStyle(color: Theme.of(context).colorScheme.primary),
                ),
              ),
              const SizedBox(height: 20),
              
              // Gender Field
              TextField(
                controller: genderController,
                decoration: InputDecoration(
                  labelText: 'Gender',
                  prefixIcon: Icon(Icons.person_outline, color: Colors.grey[600]),
                  floatingLabelStyle: TextStyle(color: Theme.of(context).colorScheme.primary),
                ),
              ),
              const SizedBox(height: 20),
              
              // Civil Status Field
              TextField(
                controller: civilStatusController,
                decoration: InputDecoration(
                  labelText: 'Civil Status',
                  prefixIcon: Icon(Icons.people_outline, color: Colors.grey[600]),
                  floatingLabelStyle: TextStyle(color: Theme.of(context).colorScheme.primary),
                ),
              ),
              const SizedBox(height: 20),
              
              // Birth Date Field
              TextField(
                controller: birthDateController,
                decoration: InputDecoration(
                  labelText: 'Birth Date',
                  prefixIcon: Icon(Icons.calendar_today, color: Colors.grey[600]),
                  floatingLabelStyle: TextStyle(color: Theme.of(context).colorScheme.primary),
                ),
                readOnly: true,
                onTap: () async {
                  final DateTime? picked = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime(1900),
                    lastDate: DateTime.now(),
                  );
                  if (picked != null) {
                    birthDateController.text = "${picked.day}/${picked.month}/${picked.year}";
                  }
                },
              ),
              const SizedBox(height: 30),
              // Register Button
              ElevatedButton(
                onPressed: checkRegister,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
                child: const Text(
                  'SIGN UP',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
              
              // Error Message
              if (isError)
                Padding(
                  padding: const EdgeInsets.only(top: 15),
                  child: Text(
                    errorMessage,
                    style: TextStyle(
                      color: Colors.red[700],
                      fontSize: 14,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              
              const SizedBox(height: 20),
              
              // Already have an account? Sign In
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Already have an account? ',
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text(
                      'Sign In',
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

