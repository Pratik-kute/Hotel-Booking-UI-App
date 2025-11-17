import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Use direct image URLs (not Google redirect links).
    // Replace these with your own valid image links.
    final List<String> placeData = [
      'https://images.unsplash.com/photo-1548013146-72479768bada?q=80&w=1200',
      'https://images.unsplash.com/photo-1541417904950-b855846fe074?q=80&w=1200',
      'https://images.unsplash.com/photo-1526779259212-939e64788e3c?q=80&w=1200',
      'https://images.unsplash.com/photo-1491553895911-0055eca6402d?q=80&w=1200',
    ];

    final List<String> heroSectionDate = [
      'Diwali Offer',
      'Chhath Puja Offer',
      'New Year',
      
    ];

    return Scaffold(
      backgroundColor: Colors.deepPurple.shade200,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        title: const Text(
          'Hotel App',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(0),
        child: Column(
          children: [
            const TextField(
              decoration: InputDecoration(
                fillColor: Colors.white,
                filled: true,
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(borderSide: BorderSide.none),
                hintText: 'Search here...',
              ),
            ),
            const SizedBox(height: 20),

            // Horizontal hero banners
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: heroSectionDate
                    .map(
                      (title) => Container(
                        margin: const EdgeInsets.only(right: 10),
                        width: 350,
                        height: 200,
                        decoration: BoxDecoration(
                          color: Colors.deepPurple.shade500,
                          borderRadius: BorderRadius.circular(20),
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              Colors.deepPurple.shade400,
                              Colors.deepPurple.shade700,
                            ],
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Align(
                            alignment: Alignment.bottomLeft,
                            child: Text(
                              title,
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),

            const SizedBox(height: 20),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'All Places',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
              ),
            ),
            const SizedBox(height: 10),

            // Grid of places
            Expanded(
              child: GridView.builder(
                itemCount: placeData.length, // ✅ important
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 3 / 4,
                ),
                itemBuilder: (context, index) {
                  final url = placeData[index];
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        // Load image, show fallback if it fails
                        Image.network(
                          url,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              color: Colors.deepPurple.shade500,
                              alignment: Alignment.center,
                              child: const Text(
                                'Image unavailable',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            );
                          },
                        ),
                        // Subtle gradient overlay for readability (optional)
                        Container(
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                              colors: [Colors.black54, Colors.transparent],
                            ),
                          ),
                        ),
                        // Simple label (index or anything you prefer)
                        Positioned(
                          left: 8,
                          bottom: 8,
                          right: 8,
                          child: Text(
                            'Place ${index + 1}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
