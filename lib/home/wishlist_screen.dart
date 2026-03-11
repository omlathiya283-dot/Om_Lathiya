import 'dart:convert';

import 'package:e_commerce_app/const/app_urls.dart';
import 'package:e_commerce_app/home/product_details_screen.dart';
import 'package:e_commerce_app/model/wishlist_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class WishlistScreen extends StatefulWidget {
  const WishlistScreen({super.key});

  @override
  State<WishlistScreen> createState() => _WishlistScreenState();
}

class _WishlistScreenState extends State<WishlistScreen> {
  List<WishlistModel> wishList = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    wishListAPI();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE3F2FD),

      appBar: AppBar(
        backgroundColor: Color(0xFF2563EB),
        title: Text("WishList", style: const TextStyle(color: Colors.white)),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(8.0),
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
                itemCount: wishList.length,
                itemBuilder: (context, index) {
                  var item = wishList[index];
                  return InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () {
                      Get.to(
                        ProductDetailsScreen(),arguments: wishList[index].id,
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
                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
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
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          children: [
                                            Text("₹ ", style: TextStyle(color: Colors.green, fontWeight: FontWeight.w400, fontSize: 18),),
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
                                    InkWell(
                                      onTap: ()
                                      {
                                        print("Wishlist ID${item.wishlistId}");
                                        deleteWishlist(item.wishlistId);
                                      },
                                      child: Container(
                                        height : 40,
                                        width: 120,
                                        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(8),
                                          border: Border.all(color: Colors.red)
                                        ),
                                        child: Row(
                                         children: [
                                           Icon(Icons.delete_forever_sharp, color: Colors.red),
                                           Text("delete",style: TextStyle(color: Colors.red),)
                                         ],
                                        ),
                                      ),
                                    )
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
    );
  }

  Future<List<WishlistModel>> wishListAPI() async {
    try {
      setState(() {
        isLoading = true;
      });
      SharedPreferences sp = await SharedPreferences.getInstance();
      String? userId = sp.getString("userId");
      var response = await http.get(
          Uri.parse("${AppUrls.wishlist}?usersid=$userId"));

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);

        setState(() {
          wishList = data
              .skip(2)
              .map<WishlistModel>((e) => WishlistModel.fromJson(e))
              .toList();

          isLoading = false;
        });
      }
    } catch (e) {
      setState(()   {
        isLoading = false;
      });
      print("Error => $e");
    }
    setState(() {
      isLoading = false;
    });

    return wishList;
  }
  Future deleteWishlist(String  id)async
  {
    try{
      var response = await http.get(Uri.parse("${AppUrls.deleteWishlist}?wishlistid=$id"));
      print("${AppUrls.deleteWishlist}wishlistid=$id");

      print("respose is ${response.body}");
      if(response.statusCode == 200)
        {
          var data = jsonDecode(response.body);
          print("Data is here $data");
          Get.showSnackbar(
            GetSnackBar(
              title: "Success",
              message: "delete your whishlist",
              backgroundColor: Colors.green,
              duration: Duration(seconds: 4),
              snackPosition: SnackPosition.BOTTOM,
            )
          );
          Navigator.pop(context);
        }
      else
        {
          print("Starus error");
        }


    }catch(e)
    {
      print("Error catch $e");

    }
    return null;
  }
  }