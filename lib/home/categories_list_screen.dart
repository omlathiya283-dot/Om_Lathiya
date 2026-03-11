import 'dart:convert';

import 'package:e_commerce_app/const/app_urls.dart';
import 'package:e_commerce_app/home/product_details_screen.dart';
import 'package:e_commerce_app/model/product_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:http/http.dart' as http;

class CategoriesListScreen extends StatefulWidget {
  const CategoriesListScreen({super.key});

  @override
  State<CategoriesListScreen> createState() => _CategoriesListScreenState();
}

class _CategoriesListScreenState extends State<CategoriesListScreen> {

  List<ProductModel>productList = [];
  bool isLoading = false;


  @override
  void initState() {
    super.initState();
    productAPI(Get.arguments['id']);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE3F2FD),

      appBar: AppBar(
        backgroundColor: Color(0xFF2563EB),
        title: Text(
          "${Get.arguments["name"]}",
          style: const TextStyle(color: Colors.white),
        ),
      ),
      body:  Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: isLoading ?
              CircularProgressIndicator()
              : GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),

                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 14,
                      crossAxisSpacing: 14,
                      childAspectRatio: 0.54),
                  itemCount: productList.length,
                  itemBuilder: (context, index){
                    return InkWell(
                      borderRadius: BorderRadius.circular(14),
                      onTap: (){
                        Get.to(ProductDetailsScreen(), arguments: productList[index].id);
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: [
                            BoxShadow(
                                color: Colors.black.withOpacity(0.08),
                                blurRadius: 10,
                                offset: Offset(0, 5)
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Stack(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.vertical(top: Radius.circular(14)),
                                  child: Image.network("${AppUrls.productImageUrl}${productList[index].photo}",
                                    width: double.infinity,fit: BoxFit.cover,height: 140,
                                  ), ),
                              ],
                            ),
                            Padding(padding: EdgeInsets.all(10),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(productList[index].title, maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                    ),),
                                  SizedBox(height: 6),

                                  /// PRICE
                                  Container(
                                    height: 40,
                                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                    decoration: BoxDecoration(
                                        border: Border.all(color: Color(0xFF000000)),
                                        borderRadius: BorderRadius.circular(6)
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Text("₹", style: TextStyle(color: Colors.green, fontWeight: FontWeight.w400, fontSize: 18),),
                                        Text(
                                          " ${productList[index].price}",
                                          maxLines: 1,
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(height: 13,),

                                  /// ADD TO CART BUTTON
                                  Container(
                                    padding: EdgeInsets.all(08),
                                    decoration: BoxDecoration(color: Color(0xFF2563EB),
                                        borderRadius: BorderRadius.circular(6)
                                    ),
                                    child: Row(
                                      children: [
                                        Icon(Icons.shopping_cart_rounded, color: Colors.white,  ),
                                        SizedBox(width: 10,),
                                        Text("Add To Cart",style: TextStyle(color: Colors.white),
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            )
                          ],
                        ),

                      ),

                    );
                  })
          ,
        ),
      ),

    );
  }
  Future<List<ProductModel>> productAPI(String id)async{
    try{
      setState(() {
        isLoading = true;
      });
      var response = await http.get(
          Uri.parse("${AppUrls.product}?categoryid=$id"));

      if(response.statusCode ==200)
        {
          var data = jsonDecode(response.body);

          setState(() {
            productList = data
                .skip(2)
                .map<ProductModel>((e)=> ProductModel.fromJson(e))
                .toList();

            isLoading = false;
          });
        }
    } catch(e){
      setState(() {
        isLoading= false;
      });

      print("Error $e");
    }
    setState(() {
      isLoading = false;
    });
    return productList;
  }
}