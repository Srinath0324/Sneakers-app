import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shop_app/pages/cart_page.dart';
import 'package:shop_app/providers/cart_provider.dart';

class ProductDetailsPage extends StatefulWidget {
  final Map<String, Object> product;

  const ProductDetailsPage({super.key, required this.product});

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  int selectedSize = 0;

  void onTap() {
    // Add to cart functionality
    if (selectedSize !=0) {
      context.read<CartProvider>(
    ).addProduct(
      {
        'id': widget.product['id'],
        'title': widget.product['title'],
        'imageUrl': widget.product['imageUrl'],
        'price': widget.product['price'],
        'company': widget.product['company'],
        'size': selectedSize,
      },
    );
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Product added to cart'),
        duration: Duration(seconds: 1),
        backgroundColor: Colors.green,
      ),
    );
    Navigator.of(context).pushReplacement(
      CupertinoPageRoute(
        builder: (context) => CartPage(),
      ),
    );

    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please select a size'),
          duration: Duration(seconds: 1),
          backgroundColor: Colors.red,
        ),
      );
    }
    

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Details'),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: Icon(Icons.arrow_back),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Text(
                widget.product['title'] as String,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              Spacer(),
              Image.asset(widget.product['imageUrl'] as String, height: 200),
              Spacer(flex: 2),
              Container(
                padding: EdgeInsets.all(20),
                height: 250,
                decoration: BoxDecoration(
                  color: Color.fromRGBO(245, 247, 249, 1),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Column(
                  children: [
                    Text(
                      '\$${widget.product['price']}',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Available Sizes:',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    SizedBox(height: 5),

                    Wrap(
                      spacing: 10,
                      children:
                          (widget.product['sizes'] as List<int>)
                              .map(
                                (size) => GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      selectedSize = size;
                                    });
                                  },
                                  child: Chip(
                                    backgroundColor:
                                        selectedSize == size
                                            ? Theme.of(context).primaryColor
                                            : null,
                                    label: Text(size.toString()),
                                  ),
                                ),
                              )
                              .toList(),
                    ),
                    SizedBox(height: 20),
                    Center(
                      child: ElevatedButton.icon(
                        onPressed: onTap,
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.symmetric(
                            horizontal: 100,
                            vertical: 15,
                          ),
                          backgroundColor: Theme.of(context).primaryColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        icon: Icon(Icons.shopping_cart, color: Colors.black),
                        label: Text(
                          'Add to Cart',
                          style: TextStyle(fontSize: 16, color: Colors.black),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
