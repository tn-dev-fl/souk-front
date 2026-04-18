import 'package:flutter/material.dart';
import 'package:birdle/pages/PLogin.dart';
import 'package:birdle/api/request.dart'; // Vérifie que le chemin est correct

class Psignup extends StatefulWidget {
  const Psignup({super.key});

  @override
  State<Psignup> createState() => _PsignupState();
}

class _PsignupState extends State<Psignup> {
  // Définition des contrôleurs
  final _nameController = TextEditingController();
  final _usernameController = TextEditingController();
  final _emailController = TextEditingGeneric();
  final _passwordController = TextEditingController();
  final _phoneController = TextEditingController();

  @override
  void dispose() {
    // Nettoyage des contrôleurs pour éviter l'erreur "Lookup failed" au dispose
    _nameController.dispose();
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void register() async {
    // On appelle la fonction API avec les valeurs actuelles
    await createUser(
      _emailController.text,
      _passwordController.text,
      _phoneController.text,
      _usernameController.text,
      _nameController.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              const Icon(Icons.person_add, size: 80, color: Colors.blue),
              const SizedBox(height: 30),

              _buildField("Full Name", Icons.person, _nameController),
              const SizedBox(height: 20),

              _buildField("Username", Icons.alternate_email, _usernameController),
              const SizedBox(height: 20),

              _buildField("Email", Icons.email, _emailController, type: TextInputType.emailAddress),
              const SizedBox(height: 20),

              _buildField("Password", Icons.lock, _passwordController, isPass: true),
              const SizedBox(height: 20),

              _buildField("Phone", Icons.phone, _phoneController, type: TextInputType.phone),
              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: register,
                  child: const Text("Register"),
                ),
              ),

              TextButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) =>  PLogin()));
                },
                child: const Text("Already have an account? Login"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget réutilisable pour les champs
  Widget _buildField(String hint, IconData icon, TextEditingController controller, {bool isPass = false, TextInputType type = TextInputType.text}) {
    return TextFormField(
      controller: controller,
      obscureText: isPass,
      keyboardType: type,
      decoration: InputDecoration(
        labelText: hint,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10.0)),
      ),
    );
  }
}

// Correction d'une petite faute de frappe plus haut pour email
class TextEditingGeneric extends TextEditingController {}