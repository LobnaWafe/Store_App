import 'package:dio/dio.dart';
import 'package:store_app/helper/api.dart';
import 'package:store_app/models/products_model.dart';

class AllCategoryData{

  //Dio dio = Dio();
  Future<List<ProductsModel>>getCategoryData({required String categoryName}) async{


     Response response  = await Api().getResponse(url: "https://fakestoreapi.com/products/category/$categoryName");
  List<dynamic> data  = response.data;
  List<ProductsModel>productsList=[];
  data.forEach((i){
  productsList.add(ProductsModel.fromJson(i));
  });
  
  if(productsList.isNotEmpty){
  print(productsList[0]);}

  return productsList;
  
  }

}