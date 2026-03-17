//ListView.builder
import 'package:flutter/material.dart';
import 'package:mina/provider/BookProvider.dart';
import 'package:mina/widget/CustomListTileCard.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF5E0006),
        foregroundColor: Colors.white,
        title: Text("Book Store"),
        centerTitle: true,
      ),

      // Body
      body: Consumer<BookProvider>(
        builder: (context, Myprovider, child) {
          var users = Myprovider.n1?.bookss;
          if (users == null) {
            Myprovider.getall();
            return Center(child: CircularProgressIndicator());
          } else {
            return ListView.builder(
              itemCount: users.length,
              itemBuilder: (context, index) {
                return CustomListTileCard(user: users[index]);
              },
            );
          }
        },
      ),
    );
  }
}
