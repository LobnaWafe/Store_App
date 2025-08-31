import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:store_app/models/products_model.dart';
import 'package:store_app/services/get_all_products.dart';
import 'package:store_app/widgets/custom_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  static const id = "HomePage";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
       appBar: AppBar(
        actions: [
          IconButton(onPressed: (){}, icon: Icon(FontAwesomeIcons.cartPlus,color: Colors.black,))
        ],
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text("News Trend",style: TextStyle(color: Colors.black),),
        centerTitle: true,

       ),

       body: Padding(
         padding: const EdgeInsets.only(left: 10,right: 10,top:60),
         child: FutureBuilder<List<ProductsModel>>(
          future: AllProductService().getProducts(),
           builder:(context,snapshot){
            if(snapshot.hasData){
              List<ProductsModel>productsList=snapshot.data!;

            return GridView.builder(clipBehavior: Clip.none,
            gridDelegate: 
           SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // columns number
            crossAxisSpacing: 10, // x-axis space
            mainAxisSpacing: 60, // y-axis space
            childAspectRatio: 1.4 //نسبه العرض و الطول
            ),
            itemCount: productsList.length
           , itemBuilder: (context,index){
            return CustomCard(product: productsList[index],);
           });
           }else{
            
            print("snap : ${snapshot.data}");
            
            return Center(
              child: CircularProgressIndicator(),
              
            );
           }
           },
         ),
       )
       
    );
  }
}

