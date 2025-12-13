import 'package:flutter/material.dart';

class StoryPage extends StatelessWidget {
  Color ColorProfile;
  Color Colorback;
  String name;
  StoryPage({
    super.key,
    required this.ColorProfile,
    required this.Colorback,
    required this.name,
  });

  @override
  Widget build(BuildContext context) {
    return
    Container(
      width: 145,
      height: 245,
      decoration: BoxDecoration(
        color: Colorback,
        borderRadius: BorderRadius.all(Radius.circular(20)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Stack(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: ColorProfile,
                borderRadius: BorderRadius.circular(25),
              ),
            ),
            Positioned(
              left: 0,
              bottom: 0,
              child: Text(
                name,
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
 
  }
}
