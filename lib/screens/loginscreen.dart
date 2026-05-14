// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:itemlist/bloc/loginbloc.dart';
// import 'package:itemlist/screens/SignupScreen.dart';
// import 'package:itemlist/screens/homescreen.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class LoginScreen extends StatefulWidget {
//   @override
//   State<LoginScreen> createState() => LoginScreenstate();
// }

// class LoginScreenstate extends State<LoginScreen> {
//   bool isObscure = true;

//   final TextEditingController emailController = TextEditingController();
//   final TextEditingController passController = TextEditingController();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Login"),
//         centerTitle: true,
//         backgroundColor:  Colors.orange,
//       ),

//       body: BlocConsumer<AuthBloc, AuthState>(
//         listener: (context, state) {

//           /// ✅ LOGIN SUCCESS
//           if (state is AuthSuccess)  async  {
//          final prefs = await SharedPreferences.getInstance();
//   await prefs.setBool("isLoggedIn", true);

//             Navigator.pushReplacement(
//               context,
//               MaterialPageRoute(builder: (_) => HomeScreen()),
//             );
//           }

//           /// ❌ ERROR → SNACKBAR
//           if (state is AuthError) {
//             ScaffoldMessenger.of(context).showSnackBar(
//               SnackBar(content: Text(state.message)),
//             );
//           }
//         },

//         builder: (context, state) {
//           return Padding(
//             padding: const EdgeInsets.all(16.0),

//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [

//                 /// 📧 EMAIL
//                 TextField(
//                   controller: emailController,
//                   decoration: const InputDecoration(
//                     labelText: "Email",
//                     border: OutlineInputBorder(),
//                   ),
//                 ),

//                 const SizedBox(height: 16),

//                 /// 🔒 PASSWORD + 👁️
//                 TextField(
//                   controller: passController,
//                   obscureText: isObscure,
//                   decoration: InputDecoration(
//                     labelText: "Password",
//                     border: const OutlineInputBorder(),

//                     suffixIcon: IconButton(
//                       icon: Icon(
//                         isObscure
//                             ? Icons.visibility
//                             : Icons.visibility_off,
//                       ),
//                       onPressed: () {
//                         setState(() {
//                           isObscure = !isObscure;
//                         });
//                       },
//                     ),
//                   ),
//                 ),

//                 const SizedBox(height: 20),

//                 /// 🔄 LOADING
//                 if (state is AuthLoading)
//                   const CircularProgressIndicator()
//                 else

//                 /// 🔐 LOGIN BUTTON
//                 SizedBox(
//                   width: double.infinity,
//                   child: ElevatedButton(
//                       style: ElevatedButton.styleFrom(
//     backgroundColor: Colors.orange, // 🔥 button color
//   ),

//                     onPressed: () {
//                       final email = emailController.text.trim();
//                       final password = passController.text.trim();

//                       if (email.isEmpty || password.isEmpty) {
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           const SnackBar(
//                             content: Text("Please fill all fields"),
//                           ),
//                         );
//                         return;
//                       }

//                       context.read<AuthBloc>().add(
//                         LoginEvent(email, password),
//                       );
//                     },
//                     child: const Text("Login"),
//                   ),
//                 ),

//                 const SizedBox(height: 20),

//                 /// 🔗 GO TO SIGNUP
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     const Text("Don't have an account? "),
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (_) => SignupScreen(),
//                           ),
//                         );
//                       },
//                       child: const Text(
//                         "Signup",
//                         style: TextStyle(
//                           color: Colors.orange,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     )
//                   ],
//                 )
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:itemlist/bloc/loginbloc.dart';
import 'package:itemlist/screens/SignupScreen.dart';
import 'package:itemlist/screens/homescreen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginScreen extends StatefulWidget {
  @override
  State<LoginScreen> createState() => LoginScreenstate();
}

class LoginScreenstate extends State<LoginScreen> {
  bool isObscure = true;

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Login"),
        centerTitle: true,
        backgroundColor: Colors.orange,
      ),

      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) async {

          /// ✅ LOGIN SUCCESS
          if (state is AuthSuccess) {
            final prefs = await SharedPreferences.getInstance();
            await prefs.setBool("isLoggedIn", true);
            await prefs.setString("username", emailController.text);

            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => HomeScreen(emailController.text)),
            );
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
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                TextField(
                  controller: emailController,
                  decoration: const InputDecoration(
                    labelText: "Email",
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 16),

                TextField(
                  controller: passController,
                  obscureText: isObscure,
                  decoration: InputDecoration(
                    labelText: "Password",
                    border: const OutlineInputBorder(),
                    suffixIcon: IconButton(
                      icon: Icon(
                        isObscure ? Icons.visibility : Icons.visibility_off,
                      ),
                      onPressed: () {
                        setState(() {
                          isObscure = !isObscure;
                        });
                      },
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                if (state is AuthLoading)
                  const CircularProgressIndicator()
                else
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                      ),
                      onPressed: () {
                        final email = emailController.text.trim();
                        final password = passController.text.trim();

                        if (email.isEmpty || password.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Please fill all fields"),
                            ),
                          );
                          return;
                        }

                        context.read<AuthBloc>().add(
                              LoginEvent(email, password),
                            );
                      },
                      child: const Text("Login"),
                    ),
                  ),

                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Don't have an account? "),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => SignupScreen(),
                          ),
                        );
                      },
                      child: const Text(
                        "Signup",
                        style: TextStyle(
                          color: Colors.orange,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    )
                  ],
                )
              ],
            ),
          );
        },
      ),
    );
  }
}