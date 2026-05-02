import 'package:flutter/material.dart';

class Page2 extends StatelessWidget {
  const Page2({super.key, required this.chats2});
  // final String penerimaTeks;
  final Map<String, String> chats2;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(chats2["pengirim"].toString()),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Text(chats2["isiPesan"].toString()),
      ),
    );
  }
}