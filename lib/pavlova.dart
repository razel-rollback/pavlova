import 'package:flutter/material.dart';

class Pavlova extends StatelessWidget {
  const Pavlova({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Ponce_Activity 1')),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Image.asset('assets/pavlova.jpg', fit: BoxFit.cover, height: 240),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Pavlova',
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 8),
                const Text(
                  'Pavlova is a meringue-based dessert named after the Russian ballerina Anna Pavlova. '
                  'It features a crisp crust and soft, light inside, topped with fruit and whipped cream. '
                  'The dessert is believed to have been created in her honor during or after one of her tours to Australia and New Zealand in the 1920s.',
                  style: TextStyle(fontSize: 16, color: Colors.black54, height: 1.5),
                ),
                const SizedBox(height: 16), 
                Center(child: buildRatingRow(),),

                const SizedBox(height: 30),
                buildRowTabs(),

              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildRatingRow() => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Row(
        children: List.generate(
          5,
          (index) => Icon(
            index < 3 ? Icons.star : Icons.star_border,
            color: Colors.amber,
            size: 20,
          ),
        ),
      ),
      const SizedBox(width: 10),

      const Text(
        '170 Reviews',
        style: TextStyle(fontSize: 16, color: Colors.black54),
      ),
    ],
  );

  Widget buildIconTab(IconData icon, String label, String value) => Column(
    children: [
      Icon(icon, color: Colors.green, size: 30),
      const SizedBox(height: 8),
      Text(label, style: const TextStyle(fontSize: 16, color: Colors.black54)),

      SizedBox(height: 4),
      Text(value, style: const TextStyle(fontSize: 14, color: Colors.black)),
    ],
  );

  Widget buildRowTabs() => Row(
    mainAxisAlignment: MainAxisAlignment.spaceAround,
    children: [
      buildIconTab(Icons.kitchen, 'PREP:', '25 min'),
      buildIconTab(Icons.timer, 'COOK:', '1 hr'),
      buildIconTab(Icons.restaurant, 'FEEDS:', '4-6'),
    ],
  );
}
