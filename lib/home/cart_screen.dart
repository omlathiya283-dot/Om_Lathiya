import 'dart:convert';

import 'package:e_commerce_app/home/product_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../const/app_urls.dart';
import '../model/add_to_cart_model.dart';
import 'checkout_screen.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  List<CartModel> cartList = [];
  double totalprice = 0.0;

  void calculateTotal() {
    double total = 0;

    for (var item in cartList)   {
      double price = double.tryParse(item.price) ?? 0;
      int qty = int.tryParse(item.quantity) ?? 1;

      total += price * qty;
    }

    setState(() {
      totalprice = total;
    });
  }

  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    cartAPI();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE3F2FD),

      appBar: AppBar(
        backgroundColor: Color(0xFF2563EB),
        title: Text(
          "My Cart",
          style: const TextStyle(color: Colors.white),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(padding: EdgeInsets.all(8.0),
          child: Column(
            children: [
              GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 1,
                    mainAxisSpacing: 10,
                    childAspectRatio: 0.97
                ),
                itemCount: cartList.length,
                itemBuilder: (context, index) {
                  var item = cartList[index];
                  return InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () {
                      Get.to(
                        ProductDetailsScreen(), arguments: item.id,
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            blurRadius: 10,
                            offset: Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Stack(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.vertical(
                                  top: Radius.circular(14),
                                ),
                                child: Image.network(
                                  "${AppUrls.productImageUrl}${item.photo}",
                                  height: 250,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ],
                          ),
                          Padding(
                            padding: EdgeInsets.all(10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.title,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                SizedBox(height: 6),

                                Row(
                                  children: [
                                    Container(
                                      height: 40,
                                      width: 120,
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 2,
                                      ),
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: Color(0xFF000000),
                                        ),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Center(
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment
                                              .center,
                                          crossAxisAlignment: CrossAxisAlignment
                                              .center,
                                          children: [
                                            Text("₹ ", style: TextStyle(
                                                color: Colors.green,
                                                fontWeight: FontWeight.w400,
                                                fontSize: 18),),
                                            Text(
                                              item.price,
                                              maxLines: 1,
                                              style: TextStyle(
                                                fontSize: 18,
                                                fontWeight: FontWeight.w500,
                                                color: Color(0xFF000000),
                                                letterSpacing: 0.5,
                                              ),
                                            ),
                                          ],

                                        ),
                                      ),

                                    ),
                                    SizedBox(width: 30,),
                                    InkWell(
                                      onTap: () {
                                        deleteCart(item.cartId);
                                      },
                                      child: Container(
                                        padding: EdgeInsets.all(08),
                                        decoration: BoxDecoration(
                                          color: Color(0xFF2563EB),
                                          borderRadius: BorderRadius.circular(
                                              6),
                                        ),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment
                                              .center,
                                          children: [
                                            Icon(
                                              Icons
                                                  .remove_shopping_cart_rounded,
                                              color: Colors.white,
                                            ),
                                            SizedBox(width: 10),
                                            Center(
                                              child: Text(
                                                "Delete To Cart",
                                                style: TextStyle(
                                                    color: Colors.white),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),

                                  ],

                                ),
                                SizedBox(height: 13),

                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),

            ],
          ),
        ),
      ),

      bottomNavigationBar: Container(
        height: 80,
        padding: const EdgeInsets.symmetric(horizontal: 16),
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
                const Text("Total Price",
                    style: TextStyle(fontSize: 12, color: Colors.grey)),
                Text(
                  "$totalprice",
                  style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  Get.to(CheckoutScreen(), arguments: 1);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE71C1C),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  "Buy Now",
                  style: TextStyle(fontSize: 18, color: Color(0xFFFFFFFF)),
                ),
              ),
            ),
          ],
        ),
      ),


    );
  }

  Future<List<CartModel>> cartAPI() async {
    try {
      setState(() {
        isLoading = true;
      });

      SharedPreferences sp = await SharedPreferences.getInstance();
      String? userId = sp.getString("userId");

      var response = await http.get(
        Uri.parse("${AppUrls.cartList}?usersid=$userId"),
      );

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);

        cartList = data
            .skip(2)
            .map<CartModel>((e) => CartModel.fromJson(e))
            .toList();

        calculateTotal();
      }

      setState(() {
        isLoading = false;
      });

      return cartList;
    } catch (e) {
      setState(() {
        isLoading = false;
      });

      return cartList;
    }
  }

  Future deleteCart(String id) async {
    try {
      var responce = await http.get(
          Uri.parse("${AppUrls.deleteCart}?cartid=$id"));
      print("${AppUrls.deleteCart}?cartid=$id");
      print("responce is ${responce.statusCode}");
      if (responce.statusCode == 200) {
        var data = jsonDecode(responce.body);
        print("Data is Here $data");

        Get.showSnackbar(
          const GetSnackBar(
            title: "Success",
            message: "Deleted to your Cart",
            backgroundColor: Colors.green,
            duration: Duration(seconds: 3),
            snackPosition: SnackPosition.BOTTOM,
          ),
        );
        Navigator.pop(context);
        // Get.back();
      } else {
        print("Status Error ");
      }
      // print(jsonDecode(data.toString()));
    } catch (e) {
      print("Error Catch $e");
    }
    return null;
  }
}