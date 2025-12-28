import 'package:first_app1/category_model.dart';
import 'package:flutter/material.dart';

class FourthPage extends StatefulWidget {
  const FourthPage({super.key});


  @override
  State<FourthPage> createState() => _FourthPageState();
}


class _FourthPageState extends State<FourthPage> {
  List<CategoryModel> categories = [];
  void _getCategories () {
    categories = CategoryModel.getCategories();
  }

  @override
  void initState()
  {
    super.initState();
    _getCategories();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("From Figma to Flutter"),),
      body: ListView(
        children: [
          Container(
            height: 150,
            //color: Colors.green,
            child: ListView.separated(
              itemCount : categories.length,
                scrollDirection: Axis.horizontal,
              separatorBuilder: (context,index)=>SizedBox(width:25,),
              itemBuilder: (context,index){
                return Container(
                  width: 100,
                  decoration: BoxDecoration(
                    color: categories[index].boxColor,
                    borderRadius: BorderRadius.circular(25.0),
                  ),
                  child: Column(
                    children: [
                      Container(
                        height: 80,
                        width: 80,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle
                        ),
                        child: Center(
                          child: Padding(padding: EdgeInsets.all(10.0),
                          child: Text(categories[index].name),),
                        ),
                      ),
                    ],
                  ),
                );
              },
                ),
          ),

        ],
      ),
    );
  }
}
class Iphone13Mini1 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 375,
          height: 812,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(color: Colors.white),
          child: Stack(
            children: [
              Positioned(
                left: 0,
                top: 732,
                child: Container(
                  width: 375,
                  height: 80,
                  decoration: BoxDecoration(color: const Color(0xFFA10C0C)),
                ),
              ),
              Positioned(
                left: 95,
                top: 460,
                child: Text(
                  'Welcome',
                  style: TextStyle(
                    color: const Color(0xFFA00B0B),
                    fontSize: 40,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              Positioned(
                left: 0,
                top: 0,
                child: Container(
                  width: 375,
                  height: 246,
                  decoration: ShapeDecoration(
                    color: const Color(0xFFA00B0B),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
