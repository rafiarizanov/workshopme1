import 'package:flutter/material.dart';
import 'checkout.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomePage2(),
    );
  }
}

class HomePage2 extends StatefulWidget {
  const HomePage2({super.key});

  @override
  State<HomePage2> createState() => _HomePage2State();
}

class _HomePage2State extends State<HomePage2> {
  String selectedCategory = 'All';

  List allProducts = [
    {
      'title': 'Berries',
      'description': 'Berries is a sweet fruit with red color.',
      'img': 'assets/berries.jpg',
      'category': 'Fruits'
    },
    {
      'title': 'Tomato',
      'description': 'Is tomato a fruit or a vegetable?',
      'img': 'assets/tomatoes.jpg',
      'category': 'Fruits'
    },
    {
      'title': 'Rosemary',
      'description': 'Leaf of rosemary is very green.',
      'img': 'assets/rosemary.jpg',
      'category': 'Herbs'
    },
    {
      'title': 'Oats',
      'description': 'Oat is good for breakfast.',
      'img': 'assets/oats.jpg',
      'category': 'Grains'
    },
  ];

  @override
  Widget build(BuildContext context) {
    var filteredProducts = selectedCategory == 'All'
        ? allProducts
        : allProducts.where((p) => p['category'] == selectedCategory).toList();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: false,
        title: Text(
          'Farmers',
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 24),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.search),
                  hintText: 'Search..',
                  fillColor: Color(0xFFD9D9D9),
                  filled: true,
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              SizedBox(height: 24),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Color(0xFFFFF9E7),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Are you a\nFarmer?',
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22, color: Colors.green, height: 1.1)),
                          SizedBox(height: 8),
                          Text('Sell your\nProducts here',
                              style: TextStyle(fontSize: 14, color: Colors.orange, fontWeight: FontWeight.w600)),
                        ],
                      ),
                    ),
                    Icon(Icons.agriculture, size: 60, color: Colors.orange),
                  ],
                ),
              ),
              SizedBox(height: 24),
              Text(
                'Categories',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
              ),
              SizedBox(height: 16),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => setState(() => selectedCategory = 'All'),
                      child: CategoryCard(title: 'All', img: 'assets/pisang.jpg', isActive: selectedCategory == 'All'),
                    ),
                    SizedBox(width: 10),
                    GestureDetector(
                      onTap: () => setState(() => selectedCategory = 'Fruits'),
                      child: CategoryCard(title: 'Fruits', img: 'assets/pisang.jpg', isActive: selectedCategory == 'Fruits'),
                    ),
                    SizedBox(width: 10),
                    GestureDetector(
                      onTap: () => setState(() => selectedCategory = 'Grains'),
                      child: CategoryCard(title: 'Grains', img: 'assets/grains.jpg', isActive: selectedCategory == 'Grains'),
                    ),
                    SizedBox(width: 10),
                    GestureDetector(
                      onTap: () => setState(() => selectedCategory = 'Herbs'),
                      child: CategoryCard(title: 'Herbs', img: 'assets/herbs.jpg', isActive: selectedCategory == 'Herbs'),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24),
              Text(
                'Browse Products',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
              ),
              SizedBox(height: 16),
              GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 20,
                  mainAxisSpacing: 20,
                  childAspectRatio: 0.7,
                ),
                itemCount: filteredProducts.length,
                itemBuilder: (context, index) {
                  var product = filteredProducts[index];
                  return ProductCard(
                    title: product['title']!,
                    description: product['description']!,
                    img: product['img']!,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CategoryCard extends StatelessWidget {
  String title;
  String img;
  bool isActive;
  CategoryCard({super.key, required this.title, required this.img, this.isActive = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(4),
      height: 56,
      decoration: BoxDecoration(
        color: isActive ? Colors.green.withOpacity(0.2) : Color(0xFFE8F5E9),
        borderRadius: BorderRadius.circular(50),
        border: isActive ? Border.all(color: Colors.green, width: 2) : null,
      ),
      child: Row(
        children: [
          CircleAvatar(backgroundImage: AssetImage(img)),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: Text(title, style: TextStyle(fontWeight: isActive ? FontWeight.bold : FontWeight.normal)),
          ),
        ],
      ),
    );
  }
}

class ProductCard extends StatefulWidget {
  String title;
  String description;
  String img;
  ProductCard({super.key, required this.title, required this.description, required this.img});

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  bool isFav = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Stack(
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => CheckoutPage(title: widget.title, img: widget.img, desc: widget.description)));
                },
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    image: DecorationImage(image: AssetImage(widget.img), fit: BoxFit.cover),
                  ),
                ),
              ),
              Positioned(
                top: 0,
                right: 0,
                child: IconButton(
                  onPressed: () => setState(() => isFav = !isFav),
                  icon: Icon(isFav ? Icons.favorite : Icons.favorite_border, color: isFav ? Colors.red : Colors.white),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 8),
        Text(widget.title, style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18)),
        Text(widget.description, maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 12, color: Colors.grey)),
      ],
    );
  }
}