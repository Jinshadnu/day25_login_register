import 'package:flutter/material.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _obscure = true;
  bool _isLoading = false;

  void _tryRegister() {
    if (formKey.currentState!.validate() ?? false) {
      //Only continue if the form fields are all valid.
      setState(() {
        _isLoading = true;
      });
      Future.delayed(Duration(seconds: 2), () {
        setState(() {
          _isLoading = false;
        });
        Navigator.pushReplacementNamed(context, '/home');
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Create an account'),
        elevation: 0,
      ),
      body: SafeArea(
          child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        child: Column(
          children: [
            Hero(
              tag: 'appLogo',
              child: CircleAvatar(
                radius: 44,
                backgroundColor: Colors.indigo,
                child: Icon(
                  Icons.lock_outline,
                  size: 44,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 14),
            const Text('Join us — it only takes a minute',
                style: TextStyle(color: Colors.black54)),
            const SizedBox(height: 18),
            Form(
              key: formKey,
              child: Column(
                children: [
                  TextFormField(
                    decoration: InputDecoration(
                        hintText: 'Enter your name',
                        labelText: 'Name',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.person_outlined)),
                    controller: _nameController,
                    validator: (v) => (v == null || v.trim().length < 2)
                        ? 'Enter your name'
                        : null,
                  ),
                  SizedBox(
                    height: 12,
                  ),
                  TextFormField(
                    decoration: InputDecoration(
                        hintText: 'Enter your email',
                        labelText: 'Email',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.email_outlined)),
                    controller: _emailController,
                    validator: (v) {
                      if (v == null || v.trim().isEmpty)
                        return 'Please enter email';
                      final emailRegex = RegExp(r"^[^@\s]+@[^@\s]+\.[^@\s]+$");
                      if (!emailRegex.hasMatch(v.trim()))
                        return 'Enter a valid email';
                      return null;
                    },
                  ),
                  SizedBox(
                    height: 12,
                  ),
                  TextFormField(
                    obscureText: _obscure,
                    decoration: InputDecoration(
                        hintText: 'Enter your password',
                        labelText: 'Password',
                        border: OutlineInputBorder(),
                        suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                _obscure = !_obscure;
                              });
                            },
                            icon: Icon(Icons.visibility_off)),
                        prefixIcon: Icon(Icons.lock_outline)),
                    controller: _passwordController,
                    validator: (v) {
                      if (v == null || v.isEmpty)
                        return 'Please enter password';
                      if (v.length < 6) return 'Password should be 6+ chars';
                      return null;
                    },
                  ),
                  SizedBox(
                    height: 12,
                  ),
                  TextFormField(
                    decoration: InputDecoration(
                        hintText: 'Confirm Password',
                        labelText: 'Password',
                        border: OutlineInputBorder(),
                        suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                _obscure = !_obscure;
                              });
                            },
                            icon: Icon(Icons.visibility_off)),
                        prefixIcon: Icon(Icons.lock)),
                    controller: _confirmPasswordController,
                    validator: (v) {
                      if (v == null || v.isEmpty)
                        return 'Confirm your password';
                      if (v != _passwordController.text)
                        return 'Passwords do not match';
                      return null;
                    },
                  ),
                  SizedBox(
                    height: 12,
                  ),
                  SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                          onPressed: () {
                            _tryRegister();
                          }, child: Text('Register'))),
                  SizedBox(
                    height: 14,
                  ),
                  TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text('Already have account? Sign In'))
                ],
              ),
            )
          ],
        ),
      )),
    );
  }
}
