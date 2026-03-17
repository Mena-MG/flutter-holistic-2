import 'package:flutter/material.dart';
import 'package:mina/model/BookModel.dart';
import 'package:mina/pages/BookDetals.dart';

class CustomListTileCard extends StatelessWidget {
  final BookModel user;
  const CustomListTileCard({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => BookDetails(book: user)),
        );
      },
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: ListTile(
          leading: user.image != null
              ? Image.network(
                  user.image!,
                  width: 50,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.book),
                )
              : const Icon(Icons.book),
          title: Text(user.title ?? 'No Title'),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(user.author ?? 'Unknown Author'),
              Text('${user.price ?? 0} \$'),
            ],
          ),
          trailing: Text(
            'Rating: ${user.rate ?? 0}',
            style: const TextStyle(
              color: const Color(0xFFD53E0F),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
