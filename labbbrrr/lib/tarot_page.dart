import 'package:flutter/material.dart';

class TarotPage extends StatelessWidget {
  const TarotPage({super.key});

  final List<String> cards = const [
    "assets/cards/card1.png",
    "assets/cards/card2.png",
    "assets/cards/card3.png",
    "assets/cards/card4.png",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tarot Cards")),
      body: GridView.builder(
        padding: const EdgeInsets.all(20),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 20,
          mainAxisSpacing: 20,
        ),
        itemCount: cards.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CardDetailPage(
                    image: cards[index],
                    tag: "card$index",
                  ),
                ),
              );
            },
            child: Hero(
              tag: "card$index",
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.asset(
                  cards[index],
                  fit: BoxFit.cover,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class CardDetailPage extends StatelessWidget {
  final String image;
  final String tag;

  const CardDetailPage({
    super.key,
    required this.image,
    required this.tag,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Hero(
          tag: tag,
          child: Image.asset(
            image,
            height: 400,
          ),
        ),
      ),
    );
  }
}