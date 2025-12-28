import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
class FifthPage extends StatefulWidget {
  const FifthPage({super.key});

  @override
  State<FifthPage> createState() => _FifthPageState();
}

class _FifthPageState extends State<FifthPage> {
  bool isVisible = true;
  List<PageViewModel> listpagesviewmodel = [PageViewModel(
    title: "first page",
    body: "This is the first page",
  ),
  PageViewModel(
    title: "second page",
    body: "This is the second page",
  ),];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text("NOB TO PRO youtube video practice"),
      ),
      body: ListView(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(25.0),
            child: Container(
              color: Colors.blue,
              height: 100,
              width: 100,
            ),
          ),
          ElevatedButton(onPressed: (){
            setState(() {
              isVisible = !isVisible;
            });
          }, child: Text("Button1")),
          Visibility(visible: isVisible,
              child: Image.network("https://static.vecteezy.com/system/resources/thumbnails/010/938/844/small/tropical-purple-butterfly-illustration-beautiful-butterfly-vector.jpg")),
          ElevatedButton(onPressed: (){}, child: Text("Button2")),
          Container(
            color: Colors.blue,
            child: FittedBox(
              child: Text("FittedBox",style: TextStyle(fontSize: 20,color: Colors.white),),
            ),
          ),
          Wrap(
            children: [
              ElevatedButton(onPressed: (){}, child: Text("Press 1")),
              SizedBox(width: 10,),
              ElevatedButton(onPressed: (){}, child: Text("Press 5")),
              SizedBox(width: 10,),
              ElevatedButton(onPressed: (){}, child: Text("Press 5")),
              SizedBox(width: 10,),
              ElevatedButton(onPressed: (){}, child: Text("Press 5")),
              SizedBox(width: 10,),
              ElevatedButton(onPressed: (){}, child: Text("Press 5")),
              SizedBox(width: 10,),
              ElevatedButton(onPressed: (){}, child: Text("Press 6")),
              SizedBox(width: 10,),
              ElevatedButton(onPressed: (){}, child: Text("Press 7")),
            ],
          ),
          CircleAvatar(
            radius: 50,
            backgroundColor: Colors.white,
            child: Image.network("https://static.vecteezy.com/system/resources/thumbnails/010/938/844/small/tropical-purple-butterfly-illustration-beautiful-butterfly-vector.jpg"),
          ),

          Flexible(flex :1,child: Container(color: Colors.orangeAccent,)),
          Expanded(flex :3,child: Container(color: Colors.blue,)),
          Flexible(flex :2,child: Container(color: Colors.green,)),
          SizedBox(height: 10,),
          RichText(text: TextSpan(style: TextStyle(
            fontSize: 20, color: Colors.black,
          ),children: <TextSpan>[
            TextSpan(text: "This is an example of the "),
            TextSpan(text: " Rich Text", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
            TextSpan(text: " Widget from "),
            TextSpan(text: "Flutter", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
          ]), ),
          ElevatedButton(onPressed: (){}, child: Text("Press 1")),
          SizedBox(width: 10,),
          ElevatedButton(onPressed: (){}, child: Text("Press 5")),
          SizedBox(width: 10,),
        ],
      ),
    );
  }
}
