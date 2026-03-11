import 'dart:convert';
import 'package:e_commerce_app/const/app_urls.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ChangePasswordScreen extends StatefulWidget {

  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {

  final oldController = TextEditingController();
  final newController = TextEditingController();
  final confirmController = TextEditingController();

  bool loading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Change Password"),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            TextField(
              controller: oldController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: "Old Password",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: newController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: "New Password",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: confirmController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: "Confirm Password",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: loading ? null : changePassword,
              child: loading
                  ?  CircularProgressIndicator(color: Colors.white)
                  :  Text("Change Password"),
            )
          ],
        ),
      ),
    );
  }

  Future<void> changePassword() async {

    if (oldController.text.isEmpty ||
        newController.text.isEmpty ||
        confirmController.text.isEmpty) {
      Get.snackbar("Error", "All fields required");
      return;
    }

    if (newController.text != confirmController.text) {
      Get.snackbar("Error", "Password mismatch");
      return;
    }

    SharedPreferences sp = await SharedPreferences.getInstance();
    String? userId = sp.getString("userId");

    if (userId == null) {
      Get.snackbar("Error", "User not found");
      return;
    }

    try {
      setState(() => loading = true);

      var response = await http.post(
        Uri.parse(AppUrls.changePassword),
        body: {
          "id": userId,
          "password": oldController.text,
          "newpassword": newController.text,
        },
      );

      var data = jsonDecode(response.body);

      Get.snackbar("Success", data["message"].toString());

      Get.back();

    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      setState(() => loading = false);
    }
  }
}