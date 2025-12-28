import 'package:first_app1/calculator_app.dart';
import 'package:first_app1/second_page.dart';
import 'package:first_app1/seventh_page.dart';
import 'package:first_app1/sixtth_page.dart';
import 'package:first_app1/third_page.dart';
import 'package:flutter/material.dart';

import 'fiftth_page.dart';
import 'fourth_page.dart';
import 'main.dart';

class FirstPage extends StatefulWidget {
  const FirstPage({super.key});

  @override
  State<FirstPage> createState() => _FirstPageState();
}

class _FirstPageState extends State<FirstPage> {
  String result="Unpressed";
  int number = 0;
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.sizeOf(context).width;
    double height = MediaQuery.sizeOf(context).height;
    return Scaffold(
      appBar: AppBar(title: Text("First Page"),backgroundColor: Colors.blue,),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(decoration: BoxDecoration(color: Colors.blue),child: Text("Drawer Header")),
            ListTile(
              leading: Icon(Icons.home),
              title: Text("Home"),
              onTap: (){
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.settings),
              title: Text("Settings"),
              onTap: (){
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
      endDrawer: Drawer(
        child: ListView(
          children: [
            ListTile(
              leading: Icon(Icons.settings),
              title: Text("Settings"),
              onTap: (){
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
      body: ListView(
        padding: EdgeInsets.all(10.0),
        children: [
          Column(
            children: [
              SizedBox(
                height: height/85,
              ),
              ElevatedButton(onPressed: (){
                print(height);
                print(width);
                print(result);
                Navigator.push(context,MaterialPageRoute(builder: (context)=>SecondPage()));
              }, child: Text("Second Page")),
              SizedBox(height: height/85,),
              ElevatedButton(onPressed: (){
                Navigator.push(context,MaterialPageRoute(builder: (context)=>ThirdPage()));
              }, child: Text("Third Page")),
              ElevatedButton(onPressed: (){
                Navigator.push(context,MaterialPageRoute(builder: (context)=>FourthPage()));
              }, child: Text("Fourth Page")),
              SizedBox(height: height/85,),
              ElevatedButton(onPressed: (){
                Navigator.push(context,MaterialPageRoute(builder: (context)=>FifthPage()));
              }, child: Text("Fifth Page")),
              SizedBox(height: height/85,),
              ElevatedButton(onPressed: (){
                Navigator.push(context,MaterialPageRoute(builder: (context)=>SixtthPage()));
              }, child: Text("Sixth Page")),
              SizedBox(height: height/85,),
              ElevatedButton(onPressed: (){
                Navigator.push(context,MaterialPageRoute(builder: (context)=>SeventhPage()));
              }, child: Text("Seventh Page")),
              SizedBox(height: height/85,),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    Container(
                      height: 100,
                      width: 100,
                      color: Colors.green,
                    ),
                    SizedBox(width: 10,),
                    Container(
                      height: 100,
                      width: 100,
                      color: Colors.blue,
                    ),
                    SizedBox(width: 10,),
                    Container(
                      height: 100,
                      width: 100,
                      color: Colors.green,
                    ),
                    SizedBox(width: 10,),
                    Container(
                      height: 100,
                      width: 100,
                      color: Colors.blue,
                    ),
                    SizedBox(width: 10,),
                    Container(
                      height: 100,
                      width: 100,
                      color: Colors.green,
                    ),
                    SizedBox(width: 10,),
                    Container(
                      height: 100,
                      width: 100,
                      color: Colors.blue,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10,),
              Container(
                height: height/10,
                width: width,
                color: Colors.red,
                child: Text("Container"),
              ),
              SizedBox(height: 10,),
              SingleChildScrollView(scrollDirection: Axis.vertical,
              child: Column(
                children: [
                  Container(
                    height: height/10,
                    width: width,
                    color: Colors.pink,
                  ),
                  SizedBox(height: height/85,),
                  Container(
                    height: height/10,
                    width: width,
                    color: Colors.green,
                  ),
                  SizedBox(height: height/85,),
                ],
              ),),
              SizedBox(height: 10,),
              FloatingActionButton(onPressed: (){
                print(result);
                setState(() {
                  result = "Pressed";
                });
              }, child: Text("Press")),
              SizedBox(height: 10,),
              Text(result,style: TextStyle(fontSize: 16,color: Colors.blue,fontWeight: FontWeight.bold),),
              SizedBox(height: height/85,),
              Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  FloatingActionButton(onPressed: (){
                    setState(() {
                       number = number+1;
                    });
                  },child: Icon(Icons.add),),
                  FloatingActionButton(onPressed: (){
                    setState(() {
                      number = number-1;
                    });
                  },child: Icon(Icons.remove),),

                ],
              ),
              SizedBox(height: height/85,),
              Text(number.toString(),style: TextStyle(fontSize: 16,color: Colors.blue,fontWeight: FontWeight.bold),),
              SizedBox(height: 10,),
              ElevatedButton(onPressed: (){
                Navigator.push(context,MaterialPageRoute(builder: (context)=>CalculatorApp()));
              }, child: Text("Calculator")),
            ],
          ),
        ],
      ),

    );
  }
}
