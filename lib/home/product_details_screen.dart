import 'dart:convert';

import 'package:e_commerce_app/const/app_urls.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'checkout_screen.dart';

class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({super.key});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  String title = '';
  String detail = '';
  String price = '';
  String photo = '';
  String weight = '';
  String size = '';
  String stock = '';

  @override
  void initState() {
    super.initState();
    print("Argument is here ${Get.arguments}");
    productDetails(Get.arguments);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2563EB),
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(Icons.arrow_back_ios_new_outlined, color: Colors.white),
        ),
        title: Text(
          "Product details",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                "${AppUrls.productImageUrl}$photo",
                width: double.infinity,
                height: 260,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 10),
            Container(
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.grey.shade900),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.shade600,
                    blurRadius: 6,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),

                  SizedBox(height: 8),

                  Row(
                    children: [
                      Text(
                        "₹",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                      SizedBox(width: 3),
                      Text(
                        price,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 5),
                  Divider(
                    color: Colors.black87
                  ),
                  SizedBox(height: 5),

                  Row(
                    children: [
                      Icon(
                        Icons.monitor_weight_outlined,
                        size: 18,
                        color: Colors.grey,
                      ),
                      SizedBox(width: 8),

                      Text(
                        "Weight : ",
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade600,
                        ),
                      ),

                      Text(
                        weight,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 10),

                  Row(
                    children: [
                      Icon(Icons.straighten, size: 18, color: Colors.grey),
                      SizedBox(width: 8),

                      Text(
                        "Size : ",
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade600,
                        ),
                      ),

                      Text(
                        size,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(
                        Icons.verified_outlined,
                        color: Colors.grey,
                        size: 18,
                      ),
                      SizedBox(width: 8),
                      Text(
                        "Stock : ",
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 14,
                        ),
                      ),
                      Text(
                        stock,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),
            Text(
              detail,
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFF6B7280),
                height: 1.5,
              ),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                       addToCart(Get.arguments);
                    },
                    icon: Icon(
                      Icons.shopping_cart_outlined,
                      color: Colors.white,
                    ),
                    label: Text(
                      "Add to Cart",
                      style: TextStyle(color: Colors.white),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2563EB),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      addToWhichlist(Get.arguments);
                    },

                    icon: Icon(Icons.favorite_border),
                    label: Text("Wishlist"),
                    style: ElevatedButton.styleFrom(
                      foregroundColor: const Color(0xFFEF4444),
                      side: BorderSide(color: Color(0xFFEF4444)),
                      padding: EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        height: 80,
        padding: EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
              offset: Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Total price",
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
                Text(
                  "₹$price",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            SizedBox(width: 16),
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  Get.to(CheckoutScreen(), arguments: 1);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFEF4444),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: Text(
                  "Buy now",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future productDetails(String id) async {
    try {
      var responce = await http.get(
        Uri.parse("${AppUrls.product}?productid=$id"),
      );

      print("responce is ${responce.statusCode}");
      if (responce.statusCode == 200) {
        var data = jsonDecode(responce.body);
        print("Data is Here $data");
        print("Title ${data[2]['title']}");
        print("Details ${data[2]['detail']}");
        print("price ${data[2]['price']}");
        print("photo ${data[2]['photo']}");
        print("weight ${data[2]['weight']}");
        print("size ${data[2]['size']}");
        print("stock ${data[2]['stock']}");

        setState(() {
          title = data[2]['title'];
          detail = data[2]['detail'];
          price = data[2]['price'];
          photo = data[2]['photo'];
          weight = data[2]['weight'];
          size = data[2]['size'];
          stock = data[2]['stock'];
        });
      } else {
        print("Status Error ");
      }
      // print(jsonDecode(data.toString()));
    } catch (e) {
      print("Error Catch $e");
    }

    return null;
  }

  Future addToWhichlist(String id) async {
    try {
      SharedPreferences sp = await SharedPreferences.getInstance();
      String? userId = sp.getString('userId');
      var respose = await http.get(
        Uri.parse("${AppUrls.addToWishlist}?productid=$id&usersid=$userId"),
      );

      print("response is ${respose.statusCode}");
      if (respose.statusCode == 200) {
        var data = jsonDecode(respose.body);
        print("Data is here$data");

        Get.showSnackbar(
          GetSnackBar(
            title: "Success",
            message: "Add to your wishlist",
            backgroundColor: Colors.green,
            duration: Duration(seconds: 1),
            snackPosition: SnackPosition.BOTTOM,
          ),
        );
        print("Status code");
      }
    } catch (e) {

      print("Error catch $e");
    }
    return null;
  }

  Future addToCart (String productId)async{
    try{
      SharedPreferences sp = await SharedPreferences.getInstance();
        String? userId =  sp.getString("userId");
        print("user id $userId");
      var response = await http.get(Uri.parse("${AppUrls.addToCart}?productid=$productId&usersid=$userId"));
      print("response is ${response.body}");
      if(response.statusCode == 200)
        {
          var data = jsonDecode(response.body);
          print("Data is here $data");
          Get.showSnackbar(
            GetSnackBar(
              title: "Success",
              message: "Added to your Cart",
                backgroundColor: Colors.green,
              duration: Duration(seconds: 1),
              snackPosition: SnackPosition.BOTTOM,
            )
          );
        }else
          {
            print("Status error ");
          }
    }catch(e)
    {
      print("Error catch $e");
    }
    return null;
  }
}
