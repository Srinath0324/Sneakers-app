import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shop_app/providers/cart_provider.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>().cart;
    return Scaffold(
      appBar: AppBar(title: Text('Cart'), centerTitle: true),
      body: cart.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.remove_shopping_cart_rounded, size: 70, color: Colors.grey),
                  Text('Your cart is empty', style: TextStyle(fontSize: 18, color: Colors.grey , fontWeight: FontWeight.bold)),
                ],
              ),
            )
          : ListView.builder(
              itemCount: cart.length,
              itemBuilder: (context, index) {
                final cartItem = cart[index];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundImage: AssetImage(cartItem['imageUrl'] as String),
                    radius: 30,
                  ),
                  title: Text(
                    cartItem['title'] as String,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  subtitle: Text('Size: ${cartItem['size']}'),
                  trailing: IconButton(
                    onPressed: () {
                      showDialog(context: context, builder: (context){
                        return AlertDialog(
                          title: Text('Remove Item', style: Theme.of(context).textTheme.titleLarge),
                          content: Text('Are you sure you want to remove this item from the cart?'),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                              child: Text('Cancel', style: TextStyle(fontWeight: FontWeight.bold,color: Colors.blue),)
                            ),
                            TextButton(
                              onPressed: () {
                                context.read<CartProvider>().removeProduct(cartItem);
                                Navigator.of(context).pop();
                              },
                              child: Text('Remove', style: TextStyle( fontWeight: FontWeight.bold , color: Colors.red),),
                            ),
                          ],
                        );
                      }
                      );

                    },
                    icon: Icon(Icons.delete, color: Colors.red),
                  ),
                );
              },
            ),
    );
  }
}
