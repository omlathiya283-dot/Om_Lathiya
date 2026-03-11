import 'dart:convert';

import 'package:e_commerce_app/const/app_urls.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:http/http.dart' as http;

import 'login_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController contactController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController password2Controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE3F2FD),
      appBar: AppBar(
        leading: IconButton(onPressed: () {
          Get.back(result: LoginScreen());
        }, icon: Icon(Icons.arrow_back_ios, color: Colors.white,)),
        backgroundColor: Color(0xFF2563EB),
        title: Text(
          "Register Screen",
          style: TextStyle(fontSize: 20, color: Colors.white),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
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
                          "Register Form",
                          style: TextStyle(
                            fontSize: 25,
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
                          color: Color(0xFF000000),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 6),
                      TextFormField(
                        keyboardType: TextInputType.emailAddress,
                        controller: emailController,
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
                            borderSide: const BorderSide(
                              color: Color(0xFF6368D9),
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 10),

                      Text(
                        "Mobile Number",
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 6),
                      TextFormField(
                        maxLength: 10,
                        keyboardType: TextInputType.number,
                        controller: contactController,
                        decoration: InputDecoration(
                          hintText: "Mobile Number",
                          prefixIcon: const Icon(
                            Icons.call,
                            color: Colors.grey,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: const BorderSide(
                              color: Color(0xFF6368D9),
                            ),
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
                        controller: passwordController,
                        obscureText: true,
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
                            borderSide: const BorderSide(
                              color: Color(0xFF6368D9),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        "Confirm Password",
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 6),
                      TextFormField(
                        controller: password2Controller,
                        obscureText: true,
                        decoration: InputDecoration(
                          hintText: "Enter Confirm Password",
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
                            borderSide: const BorderSide(
                              color: Color(0xFF6368D9),
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 20),
                      InkWell(
                        onTap: () {
                          print("Email id is here ${emailController.text}");
                          print("Contact number here ${contactController.text}");
                          print("Password is here ${passwordController.text}");
                          print("Confirm Password  is here ${password2Controller
                              .text}");
                          if (
                          emailController.text.isEmpty &&
                              contactController.text.isEmpty &&
                              passwordController.text.isEmpty &&
                              password2Controller.text.isEmpty
                          ) {
                            Get.showSnackbar(GetSnackBar(
                              backgroundColor: Colors.red,
                              duration: Duration(seconds: 2),
                              title: "Error",
                              message: "All field are required",
                            ));
                          }
                          else if (
                          !GetUtils.isEmail(emailController.text)) {
                            Get.showSnackbar(GetSnackBar(
                              backgroundColor: Colors.orange,
                              duration: Duration(seconds: 3),
                              title: "Invalid",
                              message: "Please Enter valid email",
                            ));
                          }
                          else if (contactController.text.length != 10) {
                            Get.showSnackbar(
                                GetSnackBar(
                                  backgroundColor: Colors.red,
                                  duration: Duration(seconds: 3),
                                  title: "Error",
                                  message: "Enter Valid contact number",
                                )
                            );
                          }
                          else if (passwordController.text !=
                              password2Controller.text) {
                            Get.showSnackbar(
                                GetSnackBar(
                                  backgroundColor: Colors.red,
                                  duration: Duration(seconds: 3),
                                  title: "Error",
                                  message: "Password mismatch",
                                )
                            );
                          }
                          else {
                            registerApi(emailAddress: emailController.text.toString(),
                                password: passwordController.text.toString(), mobile: contactController.text.toString());
                            Get.offAll(LoginScreen());
                          }
                        },
                        child: Container(
                          height: 50,
                          decoration: BoxDecoration(
                            color: Color(0xFF2563EB),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Center(
                            child: Text(
                              "Register",
                              style: TextStyle(
                                fontSize: 20,
                                color: Color(0xFFFFFFFF),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 15),
                      Center(

                        child: TextButton(onPressed: () {
                          Get.back();
                        }, child: Text("You Have Account To Login",
                          style: TextStyle(fontWeight: FontWeight.w800,
                              fontSize: 13,
                              color: Color(0xFF2563EB)),)),
                      ),


                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),

    );
  }
  Future<void> registerApi({
    required String emailAddress,
    required String password,
    required String mobile,
  }) async {
    try {
      var response = await http.get(
        Uri.parse(
          "${AppUrls.registerUrl}?email=$emailAddress&password=$password&mobile=$mobile",
        ),
      );

      print("response is ${response.statusCode}");

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);

        Get.showSnackbar(
          GetSnackBar(
            backgroundColor: Colors.green,
            duration: Duration(seconds: 3),
            title: "Success",
            message:
            "${data[2]['message']} Please login using your email and password",
          ),
        );

        Get.back();
      } else {
        Get.showSnackbar(
          GetSnackBar(
            backgroundColor: Colors.red,
            duration: Duration(seconds: 3),
            title: "Error",
            message: "Server error, please try again",
          ),
        );
      }
    } catch (e) {
      print("Error Catch $e");
    }
  }

}