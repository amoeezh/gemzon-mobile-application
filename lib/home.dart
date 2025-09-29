import 'package:flutter/material.dart';
// import 'package:fooder/components/card1.dart';
// import 'package:fooder/components/card2.dart';
// import 'package:fooder/components/card3.dart';
// import 'package:fooder/models/explore_recipe.dart';
import '../models/models.dart';
import '../models/screens/explore_screen.dart';
import '../models/screens/recipes_screen.dart';
import '../models/screens/grocery_screen.dart';

class Home extends StatefulWidget {
  const Home([Key? key]) : super(key: key);
  @override
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _selectedindex = 0;
  static List<Widget> pages = <Widget>[
    // Container(color: Colors.red),
    ExploreScreen(),
    // Card1(
    //     recipe: ExploreRecipe(
    //   id: '01',
    //   cardType: 'Card1',
    //   title: 'The art of Dough',
    //   subtitle: 'Editor\'s Choice',
    //   message: 'How to make a perfect Dough.',
    //   backgroundImage: 'assets/magazine_pics/mag1.png',
    // )),
    RecipesScreen(),
    // Card2(
    //     recipe: ExploreRecipe(
    //   id: '01',
    //   cardType: 'Card2',
    //   authorName: 'Blossom Black',
    //   profileImage: 'assets/profile_pics/bloss.jpeg',
    //   role: 'smoothie Connoisseur',
    //   title: 'Recipe',
    //   subtitle: 'Smoothies',
    //   message: 'Learn to make perfect Ben 10 Mr. Smothie',
    //   backgroundImage: 'assets/magazine_pics/mag2.png',
    // )),
    GroceryScreen(
      isCartEmpty: true,
    )
    // Card3(
    //     recipe: ExploreRecipe(
    //   id: '01',
    //   cardType: 'Card3',
    //   title: 'Vegan trends',
    //   tags: [
    //     'Vegan',
    //     'Carrots',
    //     'Greens',
    //     'Wheat',
    //     'Mint',
    //     'Lemongrass',
    //   ],
    //   backgroundImage: 'assets/magazine_pics/mag3.png',
    // )),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedindex = index;
    });
  }

  @override
  Widget build(BuildContext context) // is used to remove error of class
  {
    return Scaffold(
      appBar: AppBar(
          title: Text(
        'Fooder Hub',
        style: Theme.of(context).textTheme.displayLarge,
      )),
      body: pages[_selectedindex],
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.explore),
            label: 'Explore',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.book),
            label: 'Recipes',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.list),
            label: 'To Buy',
          ),
        ],
        selectedItemColor: Theme.of(context).textSelectionTheme.selectionColor,
        currentIndex: _selectedindex,
        onTap: _onItemTapped,
      ),
    );
  }
}
