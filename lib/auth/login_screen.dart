import 'dart:convert';
import 'package:e_commerce_app/auth/register_screen.dart';
import 'package:e_commerce_app/const/app_urls.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../home/home_screen.dart';
import 'forgot_password_screen.dart';

class LoginScreen extends StatefulWidget {

  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailCtrl = TextEditingController();
  TextEditingController PasswordCtrl = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE3F2FD),
      appBar: AppBar(
        backgroundColor: Color(0xFF2563EB),
        title: Text(
          "Login Screen",
          style: TextStyle(fontSize: 20, color: Colors.white),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.only(top: 120),
        child: Center(
          child: Container(
            margin: EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Text(
                      "Login Form",
                      style: TextStyle(
                        fontSize: 20,
                        color: Color(0xFF2563EB),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  SizedBox(height: 15),
                  Text(
                    "Email ID",
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 6),
                  TextFormField(
                    keyboardType: TextInputType.emailAddress,
                    controller: emailCtrl,
                    decoration: InputDecoration(
                      hintText: "Enter Email id",
                      prefixIcon: const Icon(
                        Icons.email_outlined,
                        color: Colors.grey,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(color: Color(0xFF6368D9)),
                      ),
                    ),
                  ),

                  SizedBox(height: 10),
                  Text(
                    "Password",
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 6),
                  TextFormField(
                    obscureText: true,
                    controller: PasswordCtrl,
                    decoration: InputDecoration(
                      hintText: "Enter Password",
                      suffixIcon: Icon(Icons.remove_red_eye),
                      prefixIcon: const Icon(
                        Icons.password,
                        color: Colors.grey,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(color: Color(0xFF6368D9)),
                      ),
                    ),
                  ),

                  SizedBox(height: 15),
                  GestureDetector(
                    onTap: () {
                      if (emailCtrl.text.isEmpty) {
                        print("Email Is Empty");
                        Get.showSnackbar(
                          GetSnackBar(
                            backgroundColor: Colors.red,
                            duration: Duration(seconds: 3),
                            title: "Error",
                            message: "Please Enter Email Address",
                          ),
                        );
                      } else if (PasswordCtrl.text.isEmpty) {
                        print("Password is empty");
                        Get.showSnackbar(
                          GetSnackBar(
                            backgroundColor: Colors.red,
                            duration: Duration(seconds: 3),
                            title: "Error",
                            message: "Please Enter password",
                          ),
                        );
                      } else {
                        print("Data is All filed");
                        print("Email id Is${emailCtrl.text.toString()}");
                        print(
                          "Password is emapty${PasswordCtrl.text.toString()}",
                        );
                        loginApi(
                          emailAddress: emailCtrl.text.toString(),
                          password: PasswordCtrl.text.toString(),
                        );
                      }
                    },
                    child: Container(
                      height: 40,
                      decoration: BoxDecoration(
                        color: Color(0xFF2563EB),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Text(
                          "Login",
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton(
                        onPressed: () {
                          Get.to(ForgotPasswordScreen());
                        },
                        child: Text(
                          "Forgot Password",
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 14,
                            color: Color(0xFF2563EB),
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Get.to(RegisterScreen());
                        },
                        child: Text(
                          "Create Account",
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 14,
                            color: Color(0xFF2563EB),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future loginApi({required String emailAddress, required String password,
  }) async {
    try {
      SharedPreferences sp = await SharedPreferences.getInstance();
      var response = await http.get(
        Uri.parse(
          "${AppUrls.loginUrl}?email=$emailAddress&password=$password",
        ),
      );

      print("response is ${response.statusCode}");
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        print("Data is here $data");
        print("User Id Is Here ${data[3]['id']}");
        await sp.setString("userId", data[3]['id'].toString());

        Get.showSnackbar(GetSnackBar(
          backgroundColor: Colors.green,
          duration: Duration(seconds: 2),
          title: "Success",
          message: "${data[2]['message']}",
        ));
        Get.offAll(HomeScreen());
      } else {
        print("Status Error");
      }
    } catch (e) {
      print("Error catch $e");
      return null;
    }
  }
}
