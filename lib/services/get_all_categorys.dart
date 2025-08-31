import 'package:dio/dio.dart';
import 'package:store_app/helper/api.dart';

class AllCategorysService{
 // Dio dio=Dio();
 Future<List<String>>getCategorys() async{

   Response response  = await Api().getResponse(url: "https://fakestoreapi.com/products/categories");

 List<dynamic>data=response.data;
 List<String>CategorysList=[];
 data.forEach((i){
  CategorysList.add(i);
 });
  return CategorysList;
  
 }

}