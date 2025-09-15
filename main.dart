import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Profile App',
      theme:  ThemeData(
          primarySwatch: Colors.blue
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

              //profile picture
              Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                      width: 4
                  ),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black26,
                        blurRadius: 10,
                        offset: Offset(0, 5)
                    )
                  ],
                ),
                child: ClipOval(
                    child: Image.network('https://www.bing.com/images/search?view=detailV2&ccid=%2feCIEdhV&id=D20B58CDF7867150A4DA6C435BDE16B8E0496FD8&thid=OIP._eCIEdhVfXRbVFBa7sBbpAHaEK&mediaurl=https%3a%2f%2fwww.screengeek.net%2fwp-content%2fuploads%2f2015%2f12%2fstarwarsmeaning.jpg&exph=1080&expw=1920&q=starwars&FORM=IRPRST&ck=BDD977873396199596364AC5FC1E60F6&selectedIndex=2&itb=0',
                      width: 150,
                      height: 150,
                      fit: BoxFit.cover,)
                ),
              ),
              //NAME
              SizedBox(height: 20),
              Text('Salisali,Chrisrian',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color:Colors.black87,

                ),
              ),

              //About me Section

              SizedBox(height: 30),
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius : BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black12,
                        blurRadius: 8,
                        offset: Offset(0, 3)

                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('BSIT - 306',
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.red
                      ),
                    ),
                    SizedBox(height: 10),
                    Text('I am Salisali, christian 21 years old. I live in Caloocan City. Currrently, I am 3rd college student at Global Reciprocal Colleges',
                      style:TextStyle(
                        fontSize: 16,
                        color: Colors.grey[700],
                        height: 1.5,
                      ),
                      textAlign: TextAlign.left,
                    ),
                  ],
                ),

              )
            ],
          )
      ),
    );
  }
}

