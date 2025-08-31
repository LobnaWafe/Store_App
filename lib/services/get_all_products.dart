import 'package:dio/dio.dart';
import 'package:store_app/helper/api.dart';
import 'package:store_app/models/products_model.dart';

class AllProductService{

 // Dio dio = Dio();
  Future<List<ProductsModel>>getProducts() async{
 
     Response response  = await Api().getResponse(url: "https://fakestoreapi.com/products");
  List<dynamic> data  = response.data;
   print("API response: ${response.data}"); 
  List<ProductsModel>productsList=[];
  
  data.forEach((i) {
  try {
    final product = ProductsModel.fromJson(i);
    productsList.add(product);
    print("added product: ${product.title}");
  } catch (e) {
    print("Error parsing product: $e, data: $i");
  }
});


  
  print("productlits_in_service $productsList");

  if(productsList.isNotEmpty){
  print(productsList[0]);}
  
  return productsList;
  }

}