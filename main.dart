import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Profile App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text('Profile'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        elevation: 0,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.blue,
                  width: 4,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 10,
                    offset: Offset(0, 5),
                  ),
                ],
              ),
              child: ClipOval(
                child: Image.network(
                  'https://cdna.artstation.com/p/assets/images/images/057/899/910/large/oliver-wetter-wednesday-v2-web.jpg?1672931066',
                  width: 160,
                  height: 160,
                  fit: BoxFit.cover,  // Corrected BoxFit
                ),
              ),
            ),

            //home
            SizedBox(height: 20,),
            Text(
              'WEDNESDAY',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ), // Added the missing comma here
            SizedBox(height: 8),
            Text(
              'TV Series',
              style: TextStyle(
                fontSize: 18,
                color: Colors.blue,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 30),
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 8,
                    offset: Offset(0,3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
              Text(
              'Synopsis',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            SizedBox(height: 10),
            Text(
              'Wednesday is a supernatural mystery-comedy series that follows Wednesday Addams, the iconic daughter of the Addams Family, as she navigates her teenage years. Set in the eerie and peculiar Nevermore Academy, a school for outcasts, the series focuses on Wednesday quest to uncover a series of mysterious murders that have plagued the town of Jericho, all while trying to master her psychic abilities.'
              'In addition to solving the murders, Wednesday faces typical teen angst—fitting in, dealing with friends and enemies, and, of course, managing her complicated family dynamic. Her sharp wit, dark humor, and independent streak set her apart from her peers, but its her intellect and ability to think outside the box that help her unravel the dark secrets surrounding her school and the town.'
              'The series blends elements of mystery, horror, and comedy, with gothic visuals and a modern twist on the beloved Addams Family characters. Wednesday is played by Jenna Ortega, bringing a fresh yet true-to-character portrayal of the iconic, deadpan teen with a taste for the macabre.'
              'The show offers a mix of suspense, quirky humor, and supernatural intrigue, appealing to both fans of the original Addams Family and new viewers alike.',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[700],
                height: 1.5,
              ),
              textAlign: TextAlign.left,
            )
           ],
         ),
        )
       ],
      ),
     ),
    );
  }
}
