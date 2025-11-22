import 'package:flutter/material.dart';

import 'model/product_model.dart';
import 'product_controller.dart';

class Crud extends StatefulWidget {
  const Crud({super.key});

  @override
  State<Crud> createState() => _CrudState();
}

class _CrudState extends State<Crud> {
  ProductController productController = ProductController();
  TextEditingController productNameController = TextEditingController();
  TextEditingController productIMGController = TextEditingController();
  TextEditingController productQTYController = TextEditingController();
  TextEditingController productUnitPriceController = TextEditingController();
  TextEditingController productTotalPriceController = TextEditingController();

  @override
  void initState() {
    super.initState();
    fetchProducts();
  }

  Future<void> fetchProducts() async {
    await productController.fetchProducts();
    if (mounted) {
      setState(() {});
    }
  }

  showSnackBar(String message) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  productDialouge(String title, String buttonTitle) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: productNameController,
                decoration: InputDecoration(labelText: 'Name'),
              ),
              SizedBox(height: 10),
              TextField(
                controller: productIMGController,
                decoration: InputDecoration(labelText: 'Image'),
              ),
              SizedBox(height: 10),
              TextField(
                controller: productQTYController,
                decoration: InputDecoration(labelText: 'QTY'),
              ),
              SizedBox(height: 10),
              TextField(
                controller: productUnitPriceController,
                decoration: InputDecoration(labelText: 'Unit Price'),
              ),
              SizedBox(height: 10),
              TextField(
                controller: productTotalPriceController,
                decoration: InputDecoration(labelText: 'Total Price'),
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text('Cancle'),
                  ),
                  ElevatedButton(
                    onPressed: () async {
                      await productController.createProduct(
                        Data(
                          productName: productNameController.text,
                          img: productIMGController.text,
                          qty: int.parse(productQTYController.text),
                          unitPrice: int.parse(productUnitPriceController.text),
                          totalPrice: int.parse(
                            productTotalPriceController.text,
                          ),
                        ),
                      );
                      await fetchProducts();
                      print("done done done");
                      if (mounted) {
                        Navigator.pop(context);
                      }
                    },
                    child: Text(
                      buttonTitle,
                      style: TextStyle(color: Colors.blue),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'CRUD App',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.greenAccent,
          ),
        ),
        centerTitle: true,
      ),
      body: productController.isLoading
          ? Center(child: CircularProgressIndicator())
          : GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                childAspectRatio: 0.8,
              ),
              itemCount: productController.products.length,
              itemBuilder: (context, index) {
                final item = productController.products[index];
                return Card(
                  child: Column(
                    children: [
                      SizedBox(
                        height: 150,
                        child: Image.network(
                          item.img.toString(),
                          fit: BoxFit.cover,
                        ),
                      ),
                      Text(
                        item.productName ?? 'No Name',
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        'Price: \$${item.unitPrice ?? 0} | Qty: ${item.qty ?? 0}',
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          IconButton(
                            onPressed: () {
                              productDialouge('Edit Product', 'Update');
                              showSnackBar('Product Updated');
                            },
                            icon: Icon(Icons.edit),
                          ),
                          IconButton(
                            onPressed: () async {
                              await productController
                                  .deleteProduct(item.sId.toString())
                                  .then((value) async {
                                    if (value) {
                                      await fetchProducts();
                                      showSnackBar('Product Deleted');
                                    } else {
                                      showSnackBar('Something went wrong ...!');
                                    }
                                  });
                            },
                            icon: Icon(Icons.delete),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          productDialouge('Add Product', 'Save');
          showSnackBar('Product Added');
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
