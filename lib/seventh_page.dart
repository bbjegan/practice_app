import 'package:first_app1/category_model.dart';
import 'package:first_app1/fruits_model.dart';
import 'package:flutter/material.dart';

class SeventhPage extends StatefulWidget {
  const SeventhPage({super.key});

  @override
  State<SeventhPage> createState() => _SeventhPageState();
}

class _SeventhPageState extends State<SeventhPage> {
  List<String> fruits = ["Apple", "Banana","Orange", "Guava"];

  List<FruitsModel> fruits1 = [];
  void _getFruits()
  {
    fruits1 = FruitsModel.getFruits();
  }
  @override
  void initState()
  {
    super.initState();
    _getFruits();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Seventh Page"),),
      body: ListView(
        children: [
          Align(
            alignment: Alignment.bottomCenter,
              child: ElevatedButton(onPressed: (){}, child: Text("Button-1"))),
          SizedBox(height: 10,),
          OverflowBar(
            children: [
              ElevatedButton(onPressed: (){}, child: Text("Button-2")),
              SizedBox(height: 10,),
              ElevatedButton(onPressed: (){}, child: Text("Button-3")),
              SizedBox(height: 10,),
              ElevatedButton(onPressed: (){}, child: Text("Button-4")),
              SizedBox(height: 10,),
              ElevatedButton(onPressed: (){}, child: Text("Button-5")),
              SizedBox(height: 10,),
              ElevatedButton(onPressed: (){}, child: Text("Button-6")),
              SizedBox(height: 10,),
            ],
          ),
          SizedBox(height: 10,),
          Center(
            child: Container(
              height: 120,
              width: double.infinity,
              decoration: BoxDecoration(color: Colors.blueGrey,
                borderRadius: BorderRadius.circular(20),),
              child: ClipRRect(
                child: Align(
                  alignment: Alignment.center,
                  child: FlutterLogo(size: 40,),
                ),
              ),
            ),
          ),
          SizedBox(height: 10,),
          Row(
            children: [
              Expanded(child: showBurgers()),
              SizedBox(width:10),
              Expanded(child: showBurgers()),
            ],
          ),
          SizedBox(height: 10,),
          Row(
            children: fruits.map((value)=> TextButton(onPressed:(){},child:Text(value)),).toList(),
          ),
          SizedBox(height: 10,),
           Column(
              children: [
                Text(fruits1[0].name, style: TextStyle(color: fruits1[0].color),),
                SizedBox(height: 10,),
                Text(fruits1[1].name, style: TextStyle(color: fruits1[1].color),),
                SizedBox(height: 10,),
                Text(fruits1[2].name, style: TextStyle(color: fruits1[2].color),),
                SizedBox(height: 10,),
                Text(fruits1[3].name, style: TextStyle(color: fruits1[3].color),),
                SizedBox(height: 10,),
              ],
            ),
          SizedBox(height: 10,),
          /*ListView.builder(
            itemCount: fruits1.length-1,
              itemBuilder: (context,index){
            return Column(
              children: [
                Text(fruits1[index].name, style: TextStyle(color: fruits1[index].color),),
                SizedBox(height: 10,),
              ],
            );
          })*/




        ],
      ),
    );
  }

  Widget showBurgers()
  {return Container(
    padding: EdgeInsets.all(16),
    height: 200,
    width: 200,
    color: Colors.black,
    child: ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Container(
        height: 80,
        width: 80,
        color: Colors.red,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.local_dining, size: 25,color: Colors.white,),
              Text("Dining", style: TextStyle(color: Colors.white, fontSize: 16),)
            ],
          ),
        ),

      ),
    ),
  );}
}
