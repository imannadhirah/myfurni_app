import 'dart:convert';
import 'package:flutter/rendering.dart';
import 'package:http/http.dart' as http;
import '../models/furniture.dart';

class ApiService {
  static const String baseUrl = "http://192.168.100.157:5000";

  // REGISTER
  static Future<Map<String, dynamic>> register(
    
      String name, String email, String password, String userType) async {
        print("Sending request...");
      final response = await http.post(
        Uri.parse("$baseUrl/register"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "name": name,
          "email": email,
          "password": password,
          "userType": userType
        }),
    );

    return jsonDecode(response.body);
  }

  // LOGIN
  static Future<Map<String, dynamic>>
  login(
    String email,
    String password,
  ) async {

    final response =
        await http.post(

      Uri.parse("$baseUrl/login"),

      headers: {
        "Content-Type":
            "application/json",
      },

      body: jsonEncode({

        "email": email,
        "password": password,
      }),
    );

    final data =
        jsonDecode(response.body);

    return data;
  }


 static Future<List<Furniture>> getProducts() async {

  final response = await http.get(
    Uri.parse("$baseUrl/products"),
  );

  final List data = jsonDecode(response.body);

  return data.map((item) => Furniture.fromJson(item)).toList();
}

static Future<List<Furniture>>
getSellerProducts(String sellerId) async {

  final response = await http.get(
    Uri.parse(
      "$baseUrl/seller-products/$sellerId",
    ),
  );

  final List data = jsonDecode(response.body);

  return data
      .map((item) => Furniture.fromJson(item))
      .toList();
}

static Future<Furniture>
getProductById(String productId) async {

  final response = await http.get(
    Uri.parse(
      "$baseUrl/getproducts/$productId",
    ),
  );

  final data = jsonDecode(response.body);

  return Furniture.fromJson(data);
}


static Future<Map<String, dynamic>>
updateProduct(

  String id,
  String title,
  String description,
  String brand,
  String material,
  String color,
  double price,
  String category,
  double weight,
  double maxWeight,
  double height,
  double width,
  double depth

) async {

  final response = await http.put(

    Uri.parse(
      "$baseUrl/updateproducts/$id",
    ),

    headers: {
      "Content-Type":
          "application/json",
    },

    body: jsonEncode({

      "title": title,
      "description": description,
      "brand": brand,
      "material": material,
      "color": color,
      "price": price,
      "category": category,
      "weight": weight,
      "maxWeight": maxWeight,
      "height": height,
      "width": width,
      "depth": depth
    }),
  );

  return jsonDecode(response.body);
}

static Future<Map<String, dynamic>>
deleteProduct(String productId) async {

  final response = await http.delete(

    Uri.parse(
      "$baseUrl/deleteproducts/$productId",
    ),
  );

  return jsonDecode(response.body);
}

static Future<Map<String, dynamic>>
addProduct(

  String title,
  String description,
  double price,
  String brand,
  String material,
  String color,
  String category,
  double weight,
  double maxWeight,
  double width,
  double height,
  double depth,
  String image,
  String model3D,
  String sellerId,


) async {

  final response = await http.post(

    Uri.parse(
      "$baseUrl/add_product",
    ),

    headers: {
      "Content-Type":
          "application/json",
    },

    body: jsonEncode({

      "title": title,
      "description": description,
      "price": price,
      "brand": brand,
      "material": material,
      "color": color,
      "category": category,
      "weight": weight,
      "maxWeight": maxWeight,
      "width": width,
      "height": height,
      "depth": depth,
      "image": image,
      "model_3d": model3D,
      "seller_id": sellerId,


    }),
  );

  return jsonDecode(response.body);
}

static Future<Map<String,dynamic>>
addToCart(

String userId,
String productId,

) async {

  final response = await http.post(

    Uri.parse(
      "$baseUrl/add_to_cart",
    ),

    headers: {
      "Content-Type":
          "application/json",
    },

    body: jsonEncode({

      "user_id": userId,

      "product_id": productId,
    }),
  );

  print(response.body);

  if(response.statusCode==200){

    return jsonDecode(response.body);

  } else {

    return {
      "message":
      "Failed: ${response.body}"
    };
  }
}

static Future<List<dynamic>>
getCart(String userId) async {

  final response = await http.get(

    Uri.parse(
      "$baseUrl/cart/$userId",
    ),
  );

  print(response.body);

  return jsonDecode(response.body);
}

static Future updateQuantity(

String userId,
String productId,
String action,

) async {

  final response=await http.put(

    Uri.parse(
      "$baseUrl/update_cart_quantity"
    ),

    headers:{
      "Content-Type":
      "application/json"
    },

    body:jsonEncode({

      "user_id":userId,
      "product_id":productId,
      "action":action

    }),
  );

  return jsonDecode(response.body);
}



static Future deleteCartItem(

String userId,
String productId,

) async {

  final response=await http.delete(

    Uri.parse(
      "$baseUrl/delete_cart_item"
    ),

    headers:{
      "Content-Type":
      "application/json"
    },

    body:jsonEncode({

      "user_id":userId,
      "product_id":productId,

    }),
  );

  return jsonDecode(response.body);
}



static Future checkout(

String userId,

) async {

  final response=await http.delete(

    Uri.parse(
      "$baseUrl/checkout/$userId"
    ),
  );

  return jsonDecode(response.body);
}


static Future<Map<String,dynamic>>
getProfile(String userId) async {

final response=await http.get(

Uri.parse(
"$baseUrl/profile/$userId"
),

);

return jsonDecode(response.body);

}



static Future<Map<String,dynamic>>
updateProfile(

String userId,
String name,
String phone,
String address,

) async {

final response=await http.put(

Uri.parse(
"$baseUrl/update_profile/$userId"
),

headers:{
"Content-Type":"application/json"
},

body:jsonEncode({

"name":name,
"phone":phone,
"address":address

}),
);

return jsonDecode(response.body);

}

static Future<Map<String, dynamic>>
generate3D(String imageUrl) async {

  final response = await http.post(

    Uri.parse(
      "$baseUrl/generate3d",
    ),

    headers: {
      "Content-Type":
          "application/json",
    },

    body: jsonEncode({

      "image_url":
          imageUrl,

    }),
  );

  return jsonDecode(
      response.body);
}

static Future<String>
waitForModel(

  String taskId,

) async {

  final response =
      await http.get(

    Uri.parse(
      "$baseUrl/wait3d/$taskId",
    ),
  );

  final data =
      jsonDecode(response.body);

  return data["model_url"];
}

static Future<List<dynamic>>
getRecommendations(
  String productId,
) async {

  final response =
      await http.get(

    Uri.parse(
      "$baseUrl/recommend/$productId",
    ),
  );

  return List<dynamic>.from(
    jsonDecode(
      response.body,
    ),
  );
}

}

