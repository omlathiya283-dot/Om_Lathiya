import 'package:e_commerce_app/custom_widget/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
class userScreen extends StatefulWidget {
  const userScreen({super.key});

  @override
  State<userScreen> createState() => _userScreenState();
}

class _userScreenState extends State<userScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF2563EB),
        leading: IconButton(onPressed: () => Get.back(),
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
        ),
        title: const Text(
          "User Details",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
      ),
      body: Padding(padding: EdgeInsets.all(8),
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 20,),
            Center(
              child: CircleAvatar(
                radius: 40, backgroundColor: Colors.red,),),
            CustomTextField(lableText: "userName", hintText: "person name", icon: Icon(Icons.person)),
            CustomTextField(lableText: "Contact number", hintText: "Enter Number", icon: Icon(Icons.call)),
             CustomTextField(lableText: "Email", hintText: "Email address", icon: Icon(Icons.email)),
             CustomTextField(lableText: "Password", hintText: "Password", icon: Icon(Icons.password_sharp)),
            Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                 borderRadius: BorderRadius.circular(15),
                color: Color(0xFF2563EB),
              ),
              child: Center(
                child: Text("Update", style: TextStyle(
                  fontSize: 18, color: Colors.white, fontWeight: FontWeight.w600,
                ),),
              ),
            )
          ],
        ),
      ),
      ),
    );
  }
}
