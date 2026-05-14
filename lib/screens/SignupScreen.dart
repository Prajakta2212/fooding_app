import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:itemlist/bloc/loginbloc.dart';

class SignupScreen extends StatelessWidget {
  final email = TextEditingController();
  final pass = TextEditingController();

  /// ✅ EMAIL VALIDATION
  bool isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
        .hasMatch(email);
  }

  /// ✅ PASSWORD VALIDATION
  bool isValidPassword(String password) {
    return RegExp(r'^(?=.*[@$!%*?&])(?=.*[0-9]).{8,}$')
        .hasMatch(password);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Signup"),
            backgroundColor:  Colors.orange,),

      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {

          /// ✅ SUCCESS
          if (state is AuthSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("User Created")),
            );

            Navigator.pop(context);
          }

          /// ❌ ERROR
          if (state is AuthError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },

        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.all(16.0),

            child: Column(
              children: [

                /// 📧 EMAIL
                TextField(
                  controller: email,
                  decoration: const InputDecoration(
                    labelText: "Email",
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 20),

                /// 🔒 PASSWORD
                TextField(
                  controller: pass,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: "Password",
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 20),

                /// 🔄 LOADING
                if (state is AuthLoading)
                  const CircularProgressIndicator()
                else

                /// 🆕 CREATE ACCOUNT
                ElevatedButton(
                    style: ElevatedButton.styleFrom(
    backgroundColor: Colors.orange, // 🔥 button color
  ),

                  onPressed: () {
                    final userEmail = email.text.trim();
                    final userPass = pass.text.trim();

                    /// ❌ EMPTY CHECK
                    if (userEmail.isEmpty || userPass.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Please fill all fields"),
                        ),
                      );
                      return;
                    }

                    /// ❌ EMAIL VALIDATION
                    if (!isValidEmail(userEmail)) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Enter valid email (e.g. abc@gmail.com)"),
                        ),
                      );
                      return;
                    }

                    /// ❌ PASSWORD VALIDATION
                    if (!isValidPassword(userPass)) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                              "Password must be 8+ chars, include 1 number & 1 special character"),
                        ),
                      );
                      return;
                    }

                    /// ✅ CALL BLOC
                    context.read<AuthBloc>().add(
                      SignupEvent(userEmail, userPass),
                    );
                  },
                  child: const Text("Create Account"),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}