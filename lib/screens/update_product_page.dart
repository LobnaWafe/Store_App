import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:store_app/models/products_model.dart';
import 'package:store_app/services/update_product.dart';
import 'package:store_app/widgets/custom_button.dart';
import 'package:store_app/widgets/custom_text_field.dart';

class UpdateProductPage extends StatefulWidget {
  UpdateProductPage({super.key});
  static const id = "updatePage";

  @override
  State<UpdateProductPage> createState() => _UpdateProductPageState();
}

class _UpdateProductPageState extends State<UpdateProductPage> {
  String? productName, description, image,price;

 
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    ProductsModel product =
        ModalRoute.of(context)!.settings.arguments as ProductsModel;

    return ModalProgressHUD(
      inAsyncCall: isLoading,
      child: Scaffold(
        appBar: AppBar(
          title: Text("Update Product", style: TextStyle(color: Colors.black)),
          centerTitle: true,
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 40),
                CustomTextField(
                  hintM: "Product Name",
                  onChange: (data) {
                    productName = data;
                  },
                ),
                SizedBox(height: 10),
                CustomTextField(
                  hintM: "Description",
                  onChange: (data) {
                    description = data;
                  },
                ),
                SizedBox(height: 10),
                CustomTextField(
                  hintM: "Price",
                  onChange: (data) {
                    price = data;
                  },
                  inputType: TextInputType.number,
                ),
                SizedBox(height: 10),
                CustomTextField(
                  hintM: "Image",
                  onChange: (data) {
                    image = data;
                  },
                ),
                SizedBox(height: 40),
                CustomButton(
                  buttonName: "Update",
                  onTap: () async{
                    isLoading = true;
                    setState(() {});

                    try {
                    await UpdateProducrMethos(product);
                      print("sucsses");
                    } catch (e) {
                      print("Exception=> $e");
                    }
                    isLoading = false;
                    setState(() {});
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> UpdateProducrMethos(ProductsModel product)async {

    await UpdateProductService().updateProduct(id: product.id,
      title: productName==null?product.title:productName!,
      price: price==null?product.price.toString():price.toString(),
      desc: description==null?product.description:description!,
      image: image==null?product.image:image!,
      category: product.category,
    );
  }
}
