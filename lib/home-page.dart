import 'package:facebook/Story_page.dart';
import 'package:facebook/content_page.dart';
import 'package:flutter/material.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 6,
      child: Scaffold(
        backgroundColor: const Color.fromARGB(255, 29, 28, 28),
        appBar: AppBar(
          backgroundColor: const Color.fromARGB(255, 29, 28, 28),
          title: Text("Facebook", style: TextStyle(color: Colors.white)),
          actions: [
            Icon(Icons.menu, color: Colors.white),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Icon(Icons.search, color: Colors.white, size: 30),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 10.0),
              child: Icon(Icons.chat_bubble, color: Colors.white),
            ),
          ],
        ),
        body: Column(
          children: [
            TabBar(
              tabs: [
                Tab(icon: Icon(Icons.home, color: Colors.white)),
                Tab(icon: Icon(Icons.video_call_sharp, color: Colors.white)),
                Tab(icon: Icon(Icons.people, color: Colors.white)),
                Tab(icon: Icon(Icons.storefront, color: Colors.white)),
                Tab(
                  icon: Icon(
                    Icons.notification_add_outlined,
                    color: Colors.white,
                  ),
                ),
                Tab(icon: Icon(Icons.menu, color: Colors.white)),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(18.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(40),
                    child: Image.asset(
                      'images/p-picture.png',
                      width: 35,
                      height: 35,
                      fit: BoxFit.cover,
                    ),
                  ),
                  SizedBox(
                    width: 250,
                    height: 40,
                    child: TextField(
                      decoration: InputDecoration(
                        hint: Text(
                          "What's on your mind?",
                          style: TextStyle(color: Colors.white),
                        ),
                        labelStyle: TextStyle(backgroundColor: Colors.white),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(40)),
                        ),
                      ),
                    ),
                  ),
                  Icon(Icons.image, size: 30, color: Colors.green),
                ],
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: Row(
                  children: [
                    StoryPage(
                      ColorProfile: Colors.black,
                      Colorback: Colors.blue,
                      name: "Abdelwahab salad",
                    ),
                    const SizedBox(width: 10),
                    StoryPage(
                      ColorProfile: Colors.black,
                      Colorback: Colors.blue,
                      name: "maxamed ali",
                    ),
                    const SizedBox(width: 10),
                    StoryPage(
                      ColorProfile: Colors.black,
                      Colorback: Colors.blue,
                      name: "xaliimo jamac",
                    ),
                    const SizedBox(width: 10),
                    StoryPage(
                      ColorProfile: Colors.black,
                      Colorback: Colors.blue,
                      name: "Abdelwahab",
                    ),
                    const SizedBox(width: 10),
                  ],
                ),
              ),
            ),
            ContentPage(),
          ],
        ),
      ),
    );
  }
}
