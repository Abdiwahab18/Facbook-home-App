import 'package:flutter/material.dart';

class ContentPage extends StatelessWidget {
  const ContentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          leading: ClipRRect(
            borderRadius: BorderRadius.circular(40),
            child: Image.asset(
              'images/p-picture.png',
              width: 35,
              height: 35,
              fit: BoxFit.cover,
            ),
          ),
          title: Text(
            "Abdelwahab salaad hired",
            style: TextStyle(color: Colors.white),
          ),
          subtitle: Row(children: [Text("11h."), Icon(Icons.public)]),
          trailing: SizedBox(
            width: 60,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(Icons.more_horiz, size: 30),
                Icon(Icons.close, size: 20),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15.0),
          child: Text(
            "Jimca Wanaagsan dhamaan Asxabta",
            style: TextStyle(color: Colors.white),
          ),
        ),
        Image.asset('images/p-picture.png',),
      ],
    );
  }
}
