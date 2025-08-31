import 'package:store_app/helper/api.dart';
import 'package:store_app/models/products_model.dart';

class UpdateProductService {
    Future<ProductsModel>updateProduct (
{required int id,required String title,required String price,required String desc,required String image,required String category}
  )async{
   Map<String ,dynamic> data =await Api().put(url:"https://fakestoreapi.com/products/$id",
   data:{
              "title": title,
              "price": price,
              "description": desc,
              "image": image,
              "category": category,
            } );
            print(data);
return ProductsModel.fromJson(data);
            
  }
}