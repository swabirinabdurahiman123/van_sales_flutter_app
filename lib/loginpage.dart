// import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mobiz/dashboardpage.dart';
// import 'package:http/http.dart' as http;
import 'package:mobiz/login_provider.dart';
import 'package:provider/provider.dart';

class Loginpage  extends StatefulWidget{
  const Loginpage({super.key});

  @override
  State<Loginpage> createState() => _LoginPageState();
}

class _LoginPageState extends State<Loginpage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _isPasswordHidden = true;



  final Color brandColor = Color(0xff4c4cb4);

  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;
    // return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder:(context) => DashboardPage(),
      ),
    );
  }
  // final provider =
  //      Provider.of<LoginProvider>(
  //        context,
  //        listen: false;
  //      );
  //
  //      final success = await provider.login(
  //          username:
  //               _usernameController.text.trim(),
  //          password:
  //               _passwordController.text.trim(),
  //     );
  //      if (success){
  //      ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(
  //           content: Text('Login Successful!'), backgroundColor: Colors.green,),
  //       ),
  // );
  //     } else {
  //       final errorData = jsonDecode(response.body);
  //       String errorMessage = errorData['message'] ??
  //           'Login failed. Please try again.';
  //       _showErrorMessage(errorMessage);
  //     }
  //   } catch (e) {
  //     _showErrorMessage('Network error occured. Please check your connection.',
  //     );
  //   } finally {
  //         setState(() {
  //           _isLoading = false;
  //         });
  //       }
  //   }

      void _showErrorMessage(String message) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(message), backgroundColor: Colors.red,),
        );
    }
      @override
    void dispose() {
        _usernameController.dispose();
      _passwordController.dispose();
      super.dispose();
    }
      @override
    Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
      return Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: Colors.white,
        body: Stack(
        children: [
          Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: Container(
            height: screenSize.height * 0.42,
          decoration: BoxDecoration(
          color: Colors.indigo,
          borderRadius: BorderRadius.only(
            bottomRight: Radius.circular(180),
          )
    ),
    padding: EdgeInsets.only(left: 32, top: 70),
    child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
    "Mobiz",
    style: TextStyle(
    color: Colors.white,
    fontSize: 46,
    fontWeight: FontWeight.bold,
    letterSpacing: 0.5,
    ),
    ),
    Text(
    "Sales",
    style: TextStyle(
    color: Colors.white,
    fontSize: 32,
    height: 0.9,
    ),
    ),
    ],
    ),
          ),
    ),

    Center(
      child: Center(
    child: Container(
      height: 450,
    margin: EdgeInsets.only(top: 130, left: 24, right: 24),
    padding: EdgeInsets.symmetric(horizontal: 24, vertical: 32),
    decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(16),
    boxShadow: [
      BoxShadow(
         color: Colors.black.withOpacity(0.08),
         blurRadius: 20,
         offset: Offset(0, 10),
      ),
    ]
    ),
    child: Form(
    key: _formKey,
    child: Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
    "Log In",
    style: TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.bold,
    color: Colors.black,
    ),
    ),
    SizedBox(height: 6,),

    Text(
    "Please sign in with your details",
    style: TextStyle(
    fontSize: 14,
    color: Colors.black87,
    ),
    ),
    SizedBox(height:  28,),

    TextFormField(
    controller: _usernameController,
    decoration: InputDecoration(
    hintText: 'Username',
    prefixIcon: Icon(Icons.person),
      filled: true,
      fillColor: Colors.white,

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20)
      ),
        enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: BorderSide(color: Colors.grey.shade500, width: 3),
      ),
    ),
    validator: (value) {
      if (value == null || value.trim().isEmpty){
        return "Username is required";
    }
      return null;
    }),
    SizedBox(height: 28,),

    TextFormField(
    controller: _passwordController,
    obscureText: _isPasswordHidden,
    decoration: InputDecoration(
    hintText: 'Password',
    prefixIcon: Icon(Icons.lock),
    suffixIcon: IconButton(
    icon: Icon(
    _isPasswordHidden ? Icons.visibility : Icons.visibility_off,
    color: Colors.grey.shade700,
    ),
    onPressed: () {
    setState(() {
    _isPasswordHidden = !_isPasswordHidden;
    });
    },
    ),
      fillColor: Colors.white,
      filled: true,

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20)
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: BorderSide(
          color: Colors.grey.shade500,
          width: 3,
        )
      )
    ),
    validator: (value) {
      if (value == null || value.isEmpty){
        return 'Password is required';
    }
      return null;
    }
    ),

    SizedBox(height: 50),
    Consumer<LoginProvider>(
      builder: (context, provider, child) {
        return SizedBox(
          width: double.infinity,
          height: 54,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.indigo,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 0,
            ),
            onPressed: provider.isLoading ? null : _handleLogin,
            child: provider.isLoading
                ? CircularProgressIndicator(color: Colors.white,)
                : Text(
              "Log In",
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w600
              ),
            ),
          ),
        );
      }
    ),
      ]
    )
    )
    ),
      )
    )
      ]
        )
      );

      }
      InputDecoration _inputDecration({
    required String hintText,
    required IconData icon, Widget? suffixIcon
    }) {
        return InputDecoration(
         hintText:  hintText,
         hintStyle: TextStyle(color: Color(0xff716eb2), fontSize: 16),
         prefixIcon: Icon(icon, color: Colors.grey.shade800, size: 24,),
        suffixIcon: suffixIcon,
        contentPadding: EdgeInsets.symmetric(vertical: 18, horizontal: 16),
        filled: true,
        fillColor: Colors.white,
        enabledBorder: OutlineInputBorder(
           borderRadius: BorderRadius.circular(25),
           borderSide: BorderSide(color:  Colors.grey.shade700, width: 2),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(25),
      borderSide: BorderSide(color: Colors.red, width: 1.5),
    ),
    focusedErrorBorder: UnderlineInputBorder(
       borderRadius: BorderRadius.circular(25),
       borderSide: BorderSide(color: Colors.red, width: 2),
    ),
    );
    }
}
