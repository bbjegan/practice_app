import 'package:first_app1/category_model.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '';


class SixtthPage extends StatefulWidget {
  const SixtthPage({super.key});



  @override
  State<SixtthPage> createState() => _SixtthPageState();
}

class _SixtthPageState extends State<SixtthPage> with TickerProviderStateMixin
{
  Future<List<String>> getData() async {
    await Future.delayed(Duration(seconds: 2) );
    return ["New Value 1","New Value 2","New Value 3","New Value 4"];
  }


Widget _cardShow() {
    return Card(
      elevation: 4,
      margin: EdgeInsets.all(10),
      child: Padding(
        padding: EdgeInsets.all(15),
        child: Text("This is a Card"),
      ),
    );
}

  Future<void> _showDialog() async{
    return showDialog(context: context, builder: (BuildContext context){
      return AlertDialog(
        title: Text("Alert Box", style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
        content: Text("Are you sure you want to delete item?"),
        actions: <Widget>[
          TextButton(onPressed: (){
            Navigator.of(context).pop();
          }, child: Text("Cancel")),
          TextButton(onPressed: (){
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(backgroundColor:Colors.red, content: Text("This item deleted", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),), duration: Duration(seconds: 3),));
            Navigator.of(context).pop();
          }, child: Text("delete")),
        ],
      );
    });
  }



  bool isChanged = false;
  bool pressed = false;
  bool isCard = false;
  bool isSwitched = false;
  Color scaffoldColor = Colors.blueAccent;
  late AnimationController controller;
  String textInformation = "Fluter is awesome";

  List<String> menuOptions = ["edit","delete"];


  @override
  void initState()
  {
    super.initState();
    controller = AnimationController(
        vsync: this,
        duration: Duration(seconds: 1));
  }

  @override
  Widget build(BuildContext context) {
    void trigger(){
      setState(() {
        isChanged = !isChanged;
        isChanged ? controller.forward() : controller.reverse();
      });
    }

    Size size = MediaQuery.of(context).size;
    double height = size.height;
    double width = size.width;
    double height1 = pressed? 150 : 200;
    Color color1 = pressed ? Colors.orangeAccent : Colors.blue;
    String dropdownvalue = "One";
    List<String> dropdownMenus = ["One","Two","Three","Four","Five","Six"];

    return Scaffold(
      backgroundColor: scaffoldColor,
      appBar: AppBar(),
      body: ListView(
        children: [
          Center(
            child: FutureBuilder(future: getData(), builder: (context, snapshot){
              return snapshot.connectionState==ConnectionState.waiting?CircularProgressIndicator()
                  : Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: List.generate(snapshot.data!.length, (index)=>Text(snapshot.data![index], style: TextStyle(fontSize: 25),),
                ),
                ));
            }
            ),
          ),
          SizedBox(height: 10,),
          ListTile(
            tileColor: Colors.orangeAccent,
            leading: CircleAvatar(
              radius: 30,
              backgroundColor: Colors.pinkAccent,
              child: Center(child: Icon(Icons.access_alarms_sharp, size: 20,color: Colors.white,),),
            ),
            title: Text("This is List Tile"),
            subtitle: Text("These are practice elements..."),
          ),
          SizedBox(height: 10,),
          ElevatedButton(onPressed: (){
            showModalBottomSheet(context: context, builder: (BuildContext context){
              return Container(
                height: 200,
                decoration: BoxDecoration(
                  color: Colors.orangeAccent, borderRadius: BorderRadius.circular(20.0)
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text("This is Bottom Sheet"),
                      ElevatedButton(onPressed: (){
                        Navigator.pop(context);
                      }, child: Text("Close"))
                    ],
                  ),
                ),
              );
            });
          }, child: Text("Show Bottom Sheet")),
          SizedBox(height: 10,),
          PopupMenuButton(itemBuilder: (BuildContext context)=><PopupMenuEntry>[
            PopupMenuItem(child: Text("Edit"),value: menuOptions[0],),
            PopupMenuItem(child: Text("Delete"),value: menuOptions[1],),
          ]),

          SizedBox(height: 10,),
          Switch(
            value: isSwitched,
            onChanged: (value){
              setState(() {
                isSwitched = value;
                scaffoldColor = value?Colors.orangeAccent : Colors.blue;
                print(value);
              });
            },
          ),
          SizedBox(height: 10,),
          Stack(alignment: Alignment.center,
          children: [
            Container(
              width: 200,
              height: 200,
              color: Colors.blue,
            ),
            Container(
              width: 100,
              height: 100,
              color: Colors.red,
            ),
            Positioned(
              bottom: 30,
              right: 30,
              child: CircleAvatar(radius: 30,child: Text("Bottom")),
            ),
          ],),
          DropdownMenu(
            initialSelection: 'One',
              onSelected: (String? value){
              setState(() {
                dropdownvalue = value!;
              });
              },
              dropdownMenuEntries: dropdownMenus.map((value){
                return DropdownMenuEntry(value: value, label: value);
              }).toList()),
          SizedBox(height: 10,),
          Text("Height : {$height.toString()}"),
          Text("Width : {$width.toString()}"),
          SizedBox(height: 10,),
          ElevatedButton(onPressed:(){
            _showDialog();
          }, child: Text("Alert Box")),
          SizedBox(height: 10,),
    ElevatedButton(onPressed: (){
      setState(() {
        isCard = !isCard;
      });
    }, child: !isCard ? Text("Click for show Card"):Text("Click for hide Card")),
          isCard?
          Card(
            elevation: 4,
            color: Colors.blue,
            margin: EdgeInsets.all(10),
            child: Padding(
              padding: EdgeInsets.all(15),
              child: Text("This is a Card", style: TextStyle(color: Colors.white),),
            ),
          ): SizedBox(height: 10,),
          Center(child: Text("Google Fonts",style: GoogleFonts.aguafinaScript().copyWith(fontSize: 60))),
          SizedBox(height: 10,),
          Center(child: SelectableText("Google Fonts",style: GoogleFonts.sail().copyWith(fontSize: 60))),
          SizedBox(height: 10,),
          Container(
            height: 100,
            width: 100,
            child: Image.asset("images/flutter_logo.png"),
          ),

          GestureDetector(
            onTap: ()=>Navigator.of(context).pushNamed("/next"),
            child: Hero(
              tag: "hero",
              child: Image.network("https://rukminim2.flixcart.com/image/480/640/juk4gi80/poster/3/f/v/large-newposter8099-movie-hulk-hd-wallpaper-background-poster-original-imaf5z4p3dvcaat8.jpeg?q=90"),
            ),
          ),
          SizedBox(height: 10,),
          Container(child: IconButton(onPressed: (){}, iconSize:50,icon: AnimatedIcon(icon: AnimatedIcons.menu_home, progress: controller, color: Colors.orangeAccent,))),
          SizedBox(height: 10,),
          AnimatedContainer(duration: Duration(seconds: 2), color: color1, height: height1,),
          SizedBox(height: 10,),
          Text(textInformation ?? "No information", style: TextStyle(fontSize: 25),),
          SizedBox(height: 10,),
          InteractiveViewer(child: Image.network("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR4So54r3LpfCZp_6nqcfsFQhVtGmqf4VgqcQ&s")),

        ],
      ),
    );
  }
}
