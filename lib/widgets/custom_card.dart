
import 'package:flutter/material.dart';
import 'package:store_app/models/products_model.dart';
import 'package:store_app/screens/update_product_page.dart';

class CustomCard extends StatelessWidget {
  CustomCard({ required this.product,
    super.key,
  });

 ProductsModel product;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        Navigator.pushNamed(context, UpdateProductPage.id,arguments: product);
      },
      child: Stack(
         clipBehavior: Clip.none,
          children: [
            Container(
            //  height: 120,
            //  width: 150,
             decoration: BoxDecoration(
               boxShadow: [
                 BoxShadow(
                   blurRadius: 50,
                   color: Colors.grey.withValues(alpha: 0.3),
                   offset: Offset(10, 30),
                   spreadRadius: 0
                 )
               ]
             ),
              child: Card(
               elevation: 10,
               child: Padding(
                 padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                 child: Column(
                   mainAxisAlignment: MainAxisAlignment.end,
                   crossAxisAlignment: CrossAxisAlignment.start,
                   children: [
                     Text(product.title.substring(0,10),style: TextStyle(color: Colors.grey),),
                     SizedBox(height: 3,),
                     Row(
                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                       children: [
                         Text(r"$""${product.price}",style: TextStyle(color: Colors.black),),
                         Icon(Icons.favorite,color: Colors.red,)
                       ],
                     )
                   ],
                 ),
               ),
              ),
            ),
            Positioned(
             right: 25,
             top: -50,
             child: Image.network(product.image,height: 100,width: 100,)
            //  child: Image.asset("assets/handbag.png",height: 100,)
             ),
          ],
        ),
    );
  }
}