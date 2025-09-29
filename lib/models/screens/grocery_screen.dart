import 'package:flutter/material.dart';
// Import the file where RecipeScreen is defined
import 'recipes_screen.dart';

class GroceryScreen extends StatelessWidget {
  final bool isCartEmpty;

  GroceryScreen({required this.isCartEmpty});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Grocery Screen'),
      ),
      body: isCartEmpty ? _buildEmptyCart(context) : _buildGroceryListView(),
    );
  }

  Widget _buildEmptyCart(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset('assets/empty.jpg'),
          SizedBox(height: 16),
          MaterialButton(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => RecipesScreen()),
              );
            },
            color: Colors.blue,
            child: Text('Browse Items'),
          ),
        ],
      ),
    );
  }

  Widget _buildGroceryListView() {
    // Replace this with your implementation of the grocery list view
    return Text('Grocery List View');
  }
}
