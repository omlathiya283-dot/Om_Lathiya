import 'dart:convert';

import 'package:e_commerce_app/const/app_urls.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  TextEditingController nameController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController landmarkController = TextEditingController();
  TextEditingController contactNumberController = TextEditingController();
  TextEditingController pinCodeController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController remarkController = TextEditingController();
  @override
  void initState() {
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF2563EB),
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
        ),
        title: const Text(
          "Checkout",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
      ),
      body:
      Card(
        color: Colors.white,
        
        child: Container(
         margin: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 15),
                Text(
                  "Name : ",
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 6),
                TextFormField(
                  controller: nameController,
                  decoration: InputDecoration(
                    hintText: "Enter Your Name Here ",
                    prefixIcon: const Icon(
                      Icons.person,
                      color: Colors.grey,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Color(0xFF6368D9),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 15),
                Text(
                  "Address : ",
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 6),
                TextFormField(
                  controller: addressController,
                  decoration: InputDecoration(
                    hintText: "Enter Your Address Here ",
                    prefixIcon: const Icon(
                      Icons.home,
                      color: Colors.grey,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Color(0xFF6368D9),
                      ),
                    ),
                  ),
                ),
                //TODO Landmark
                SizedBox(height: 15),
                Text(
                  "Landmark : ",
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 6),
                TextFormField(
                  controller: landmarkController,
                  decoration: InputDecoration(
                    hintText: "Enter Your Landmark Here ",
                    prefixIcon: const Icon(
                      Icons.home,
                      color: Colors.grey,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Color(0xFF6368D9),
                      ),
                    ),
                  ),
                ),
                //TODO Contact
                SizedBox(height: 15),
                Text(
                  "Contact Number : ",
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 6),
                TextFormField(
                  controller: contactNumberController,
                  maxLength: 10,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    hintText: "Enter Your Contact Number ",
                    prefixIcon: const Icon(
                      Icons.call,
                      color: Colors.grey,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Color(0xFF6368D9),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 15),
                Text(
                  "City : ",
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 6),
                TextFormField(
                  controller: cityController,
                  decoration: InputDecoration(
                    hintText: "Enter Your City ",
                    prefixIcon: const Icon(
                      Icons.cabin,
                      color: Colors.grey,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Color(0xFF6368D9),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 15),
                Text(
                  "Pin code : ",
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 6),
                TextFormField(
                  controller: pinCodeController,
                  keyboardType: TextInputType.phone ,
                  maxLength: 06,
                  decoration: InputDecoration(
                    hintText: "Enter Your Pin code ",
                    prefixIcon: const Icon(
                      Icons.pin_drop,
                      color: Colors.grey,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Color(0xFF6368D9),
                      ),
                    ),
                  ),
                ),

                //TODO Remarks
                SizedBox(height: 15),
                Text(
                  "Remarks : ",
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 6),
                TextFormField(
                  controller: remarkController,
                  decoration: InputDecoration(
                    hintText: "Enter Your Remarks ",
                    prefixIcon: const Icon(
                      Icons. abc,
                      color: Colors.grey,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Color(0xFF6368D9),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 15,),
                InkWell(
                  onTap: ()
                  {
                    if(nameController.text.isEmpty && contactNumberController.text.isEmpty
                    && cityController.text.isEmpty && pinCodeController.text.isEmpty &&
                        remarkController.text.isEmpty && addressController.text.isEmpty && landmarkController.text.isEmpty
                    ) {
                      Get.showSnackbar(
                        GetSnackBar(
                          title: "fail",
                          message: "Please fill all field",
                          backgroundColor: Colors.red,
                          borderColor: Colors.black87,
                          snackPosition: SnackPosition.BOTTOM,
                          duration: Duration(seconds: 1),

                        ),
                      );
                    }
                      else if(
                        contactNumberController.text.length !=  10
                    ){
                        Get.showSnackbar(
                          GetSnackBar(
                            title: "Fail",
                            message: "Please enter valid Contact Number",
                            backgroundColor: Colors.red,
                            borderColor: Colors.black87,
                            snackPosition: SnackPosition.BOTTOM,
                            duration: Duration(seconds: 1),


                          )
                        );
                      }
                        else if (pinCodeController.text.length != 6) {
                      Get.showSnackbar(
                          GetSnackBar(
                            title: "Fail",
                            message: "Please enter valid pinCode",
                            borderColor: Colors.black87,
                            backgroundColor: Colors.red,
                            snackPosition: SnackPosition.BOTTOM,
                            duration: Duration(seconds: 1),
                          )
                      );
                    }
                       else
                       {
                         print("All Field Are Proper ");
                       }
                       checkoutAPI(context);
                    },
                  child: Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: Color(0xFF2563EB),

                    ),
                    child: Center(child: Text("Place Order",style: TextStyle(fontSize: 18,color: Colors.white,fontWeight: FontWeight.w800),)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),

    );
  }
    Future checkoutAPI(BuildContext context)async{
    try{
      SharedPreferences sp = await SharedPreferences.getInstance();
      String? userId = sp.getString("userId");

      var response = await http.post(Uri.parse("${AppUrls.checkout}?usersid=$userId&fullname=${nameController.text.toString()}&address1=${addressController.text.toString()}&address2=${landmarkController.text.toString()}&mobile=${contactNumberController.text.toString()}&city=${cityController.text.toString()}&pincode=${pinCodeController.text.toString()}&remarks=${remarkController.text.toString()}"));
    print("respose is ${response.statusCode}");
    if(response.statusCode == 200)
      {
        var data = jsonDecode(response.body);
        print("data is here $data");
      }
    else
      {
        print("Stattus Error ");

      }
    }catch(e)
      {
        print("Error Catch $e");

      }
    Get.showSnackbar(
          GetSnackBar(
            backgroundColor: Colors.green,
            duration: Duration(seconds: 3),
            title: "Sucess",
            message: "Order Placed",
      )
    );
    Navigator.pop(context);
    return null;
    }
}