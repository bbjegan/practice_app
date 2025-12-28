import 'package:first_app1/values.dart';
import 'package:flutter/material.dart';

class ThirdPage extends StatefulWidget {
  const ThirdPage({super.key});

  @override
  State<ThirdPage> createState() => _ThirdPageState();
}

class _ThirdPageState extends State<ThirdPage> {
  Color primarycolor = Colors.blue;
  int index = 0;

  @override
  Widget build(BuildContext context) {
    double screenheight = MediaQuery.of(context).size.height;
    double screenwidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.blue,title: Text("Third Page",style: TextStyle(color: Colors.white),),),
      body: ListView(
        children: [
          Column(
            children: Values.colorlist.map((value)=>CircleAvatar(radius: 50,backgroundColor: value=="red"?Colors.red :value=="green"?Colors.green : Colors.blue,
      child: Text(value),),).toList(),
          ),
        SizedBox(height: screenheight*0.10,),
        Row(
          children: [
            Container(
              height: screenheight*0.25,
              width: screenwidth*0.15,
              color: Colors.blue,
            ),
            SizedBox(width: screenwidth*0.05,),
            Container(
              height: screenheight*0.25,
              width: screenwidth*0.15,
              color: Colors.green,
            ),
            SizedBox(width: screenwidth*0.05,),
            Container(
              height: screenheight*0.25,
              width: screenwidth*0.15,
              color: Colors.red,
            ),
            SizedBox(width: screenwidth*0.05,),
            Container(
              height: screenheight*0.25,
              width: screenwidth*0.15,
              color: Colors.pink,
            ),
          ],
        ),
          SizedBox(height: screenheight*0.10,),
        smallButton("Click"),
          SizedBox(height: screenheight*0.10,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(onPressed: (){
                setState(() {
                  index = 0;
                });
              }, child: Text("0")),
              ElevatedButton(onPressed: (){
                setState(() {
                  index = 1;
                });
              }, child: Text("1")),
              ElevatedButton(onPressed: (){
                setState(() {
                  index = 2;
                });
              }, child: Text("2"))
            ],
          ),
          IndexedStack(
            index: index,
            children: [
              Center(
                child: Image.network("https://images.unsplash.com/photo-1765881312316-a9dc81ba1065?q=80&w=870&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D"),
              ),
              Center(
                child: Image.network("https://images.unsplash.com/photo-1761839258575-038fef381ee7?q=80&w=870&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDF8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D"),
              ),
              Center(
                child: Image.network("https://plus.unsplash.com/premium_photo-1765842914647-742af308db74?q=80&w=1100&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D"),
              ),
            ],
          ),
        ]




      ),
    );
  }

  Widget smallButton(String name)
  {
    return InkWell(
      onTap: (){
        setState(() {
          primarycolor = Colors.red;
        });
      },
      child: Container(
          height: 300,
          width: 300,
          color: primarycolor,
          padding: const EdgeInsets.all(12.0),
          child: Center(child: Text(name),)
      ),
    );
  }
}
