class CartModel {
  String id;
  String cartId;
  String title;
  String price;
  String quantity;
  String weight;
  String size;
  String photo;
  String detail;

  CartModel({
    required this.id,
    required this.cartId,
    required this.title,
    required this.price,
    required this.quantity,
    required this.weight,
    required this.size,
    required this.photo,
    required this.detail,
  });

  // Convert JSON to Object
  factory CartModel.fromJson(Map<String, dynamic> json) {
    return CartModel(
      id: json['id'] ?? '',
      cartId: json['cartid'] ?? '',
      title: json['title'] ?? '',
      price: json['price'] ?? '',
      quantity: json['quantity'] ?? '',
      weight: json['weight'] ?? '',
      size: json['size'] ?? '',
      photo: json['photo'] ?? '',
      detail: json['detail'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'cartid': cartId,
      'title': title,
      'price': price,
      'quantity': quantity,
      'weight': weight,
      'size': size,
      'photo': photo,
      'detail': detail,
    };
  }
}
