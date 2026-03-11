import 'dart:convert';

import 'package:e_commerce_app/home/product_details_screen.dart';
import 'package:e_commerce_app/home/wishlist_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:http/http.dart' as http;

import '../auth/change_password_screen.dart';
import '../auth/login_screen.dart';
import '../const/app_urls.dart';
import '../model/category_model.dart';
import '../model/product_model.dart';
import '../user_profile/user_screen.dart';
import 'cart_screen.dart';
import 'categories_list_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<CategoryModel> categoryList = [];
  List<ProductModel> productList = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    categoriesAPI();
    productAPI();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE3F2FD),
      appBar: AppBar(
        backgroundColor: Color(0xFF2563EB),
        title: Text("Home", style: TextStyle(color: Colors.white)),
      ),
      drawer: Drawer(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF2563EB), Color(0xFF2563EB)],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundImage: AssetImage(
                      "assets/images/user_profile.png",
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    "Welcome back 👋",
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "Abc User 🧑",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            ListTile(
              leading: Icon(Icons.favorite, color: Color(0xFF2563EB), size: 30),
              title: Text(
                "Wishlist",
                style: TextStyle(fontSize: 20, color: Colors.black),
              ),
              onTap: () {
                Get.to(WishlistScreen());
              },
            ),
            SizedBox(height: 5),
            const Divider(
              color: Colors.black,
            ),

            ListTile(
              leading: Icon(
                CupertinoIcons.cart_fill,
                color: Color(0xFF2563EB),
                size: 30,
              ),
              title: Text(
                "My Cart",
                style: TextStyle(fontSize: 20, color: Colors.black),
              ),
              onTap: () {
                Get.to(CartScreen());
              },
            ),
            SizedBox(height: 5),
            const Divider(color: Colors.black,),

            ListTile(
              leading: Icon(
                Icons.shopping_bag,
                color: Color(0xFF2563EB),
                size: 30,
              ),
              title: Text(
                "My Orders",
                style: TextStyle(fontSize: 20, color: Colors.black),
              ),
              onTap: () {},
            ),
            SizedBox(height: 5),
            const Divider(color: Colors.black,),

            ListTile(
              leading: Icon(
                CupertinoIcons.lock_circle_fill,
                color: Color(0xFF2563EB),
                size: 30,
              ),
              title: const Text(
                "Change Password",
                style: TextStyle(fontSize: 20, color: Colors.black),
              ),
              onTap: () {
                Get.to(ChangePasswordScreen());
              },
            ),
            SizedBox(height: 5),
            const Divider(
              color: Colors.black,
            ),

            ListTile(
              leading: Icon(Icons.person, color: Color(0xFF2563EB), size: 30),
              title: const Text(
                "User Profile",
                style: TextStyle(fontSize: 20, color: Colors.black),
              ),
              onTap: () {
                Get.to(userScreen());
              },
            ),
            SizedBox(height: 5),

            const Divider(
              color: Colors.black,
            ),

            ListTile(
              leading: Icon(Icons.logout, color: Colors.red, size: 30),
              title: Text(
                "Logout",
                style: TextStyle(fontSize: 20, color: Colors.red),
              ),
              onTap: () {
                Get.offAll(LoginScreen());
              },
            ),
            Divider(
              color: Colors.black,
            )
          ],
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(8.0),
          child: Column(
            children: [
              Text(
                "Categories",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
              ),
              SizedBox(height: 10),
              SizedBox(
                height: 50,
                child: SizedBox(
                  height: 70,
                  child: ListView.builder(
                    itemCount: categoryList.length,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return InkWell(
                        borderRadius: BorderRadius.circular(18),
                        onTap: () {
                          Get.to(
                            CategoriesListScreen(),
                            arguments: {
                              "id" : categoryList[index].id.toString(),
                              "name" : categoryList[index].title.toString()
                            },
                          );
                        },
                        child: Container(
                          width: 150,
                          margin:  EdgeInsets.only(right: 12),
                          padding:  EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            gradient:  LinearGradient(
                              colors: [Color(0xFF2563EB), Color(0xFF1E40AF)],
                            ),
                            borderRadius: BorderRadius.circular(13),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.blue.withOpacity(0.3),
                                blurRadius: 6,
                                offset:  Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              Container(
                                height: 40,
                                width: 35,
                                decoration: BoxDecoration(color: Colors.white),
                                child: Image.network(
                                  "${AppUrls.imageUrlCategory}${categoryList[index].photo}",
                                ),
                              ),
                               SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  categoryList[index].title,
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              SizedBox(height: 20),
              GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: productList.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 14,
                  crossAxisSpacing: 14,
                  childAspectRatio: MediaQuery.of(context).devicePixelRatio * 0.19,
                ),
                itemBuilder: (context, index) {
                  return InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () {
                      Get.to(
                        ProductDetailsScreen(),
                        arguments: productList[index].id,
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
                          Image.network(
                            "${AppUrls.productImageUrl}${productList[index].photo}",
                            height: 140,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                          Padding(
                            padding: EdgeInsets.all(10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  productList[index].title,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                SizedBox(height: 6),

                                Container(
                                  height: 40,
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
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        Text("₹ ", style: TextStyle(color: Colors.green, fontWeight: FontWeight.w400, fontSize: 18),),
                                        Text(
                                          productList[index].price,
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
                                SizedBox(height: 13),

                                InkWell(
                                  onTap: ()
                                  {
                                    Get.to(());
                                  },
                                  child: Container(
                                    padding: EdgeInsets.all(08),
                                    decoration: BoxDecoration(
                                      color: Color(0xFF2563EB),
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: Row(
                                      children: [
                                        Icon(
                                          Icons.shopping_cart_rounded,
                                          color: Colors.white,
                                        ),
                                        SizedBox(width: 10),
                                        Text(
                                          "Add To Cart",
                                          style: TextStyle(color: Colors.white),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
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
    );
  }

  Future<List<CategoryModel>> categoriesAPI() async {
    try {
      var response = await http.get(Uri.parse(AppUrls.category));

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);

        setState(() {
          categoryList = data
              .skip(2)
              .map<CategoryModel>((e) => CategoryModel.fromJson(e))
              .toList();
        });

      }
    } catch (e) {
      print("Error => $e");
    }

    return categoryList;
  }

  /*---------------------------------------------------------------------------------------------------------------------------------*/
  Future<List<ProductModel>> productAPI() async {
    try {
      setState(() {
        isLoading = true;
      });
      var response = await http.get(Uri.parse(AppUrls.product));

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);

        setState(() {
          productList = data
              .skip(2)
              .map<ProductModel>((e) => ProductModel.fromJson(e))
              .toList();

          isLoading = false;
        });

      }
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      print("Error => $e");
    }
    setState(() {
      isLoading = false;
    });

    return productList;
  }
}
