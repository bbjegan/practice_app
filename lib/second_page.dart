import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'node_model.dart';

class SecondPage extends StatefulWidget {
  const SecondPage({super.key});

  @override
  State<SecondPage> createState() => _SecondPageState();
}

class _SecondPageState extends State<SecondPage> {
  TextEditingController titleController = TextEditingController();
  TextEditingController descController = TextEditingController();
  String title ="";
  String desc = "";

  List<Note> notes = [];


  Future<void> addNote(Note note, BuildContext context) async {
     FirebaseFirestore db = FirebaseFirestore.instance;
     await db.collection("first_app1").doc(DateTime.now().toString()).set(
      Note.toMap(note)
      ).then((value)=>{
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Added")))
      });
  }

  Future<void> getNotes() async {
    QuerySnapshot snapshot = await FirebaseFirestore.instance.collection("first_app1").get();
    for(DocumentSnapshot doc in snapshot.docs)
      {
        var noteData = doc.data() as Map<String,dynamic>;
        notes.add(Note.fromMap(noteData));
      }
    setState(() {

    });
  }

  Widget AddNote_page1()
  {
    return Column(
      children: [
        TextFormField(
          controller: titleController,
        ),
        SizedBox(height: 10,),
        TextFormField(
          controller: descController,
        ),
        SizedBox(height: 10,),
        ElevatedButton(onPressed: ()async{
          title = titleController.text.trim();
          desc = descController.text.trim();

          await addNote(Note(title,desc), context);

        }, child: Text("ADD")),
        SizedBox(height: 20,),
        Text(title),
        SizedBox(height: 10,),
        Text(desc),
      ],
    );
  }


  @override
  void initState(){
    super.initState();
    getNotes();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Notes App"),backgroundColor: Colors.blue,),
      body: notes.isEmpty ? Center(
        child: CircularProgressIndicator(
          value: 0.5,
          valueColor: AlwaysStoppedAnimation(Colors.green),
          backgroundColor: Colors.grey[200],
          strokeWidth: 5.0,
          strokeCap: StrokeCap.round,
        ),//Text("Add notes please..."),
      ) :
          RefreshIndicator(
            onRefresh: ()async{
              await getNotes();
            },
            child: ListView.builder(itemBuilder: (context,index){
              Note note = notes[index];
              CircularProgressIndicator();
              return ListTile(
                leading: Text(note.title[0].toUpperCase(), style: TextStyle(fontSize: 20),),
                title: Text(note.title),
                subtitle: Text(note.desc),
              );
            }, itemCount: notes.length,),
          ),
      floatingActionButton: FloatingActionButton(onPressed: (){
        showDialog(context: context, builder: (context)=>
            AlertDialog(
              title: Text("Add Note"),
              content: Column(
                children: [
                  TextFormField(
                    controller: titleController,
                  ),
                  SizedBox(height: 10,),
                  TextFormField(
                    controller: descController,
                  ),
                  SizedBox(height: 10,),
                  ElevatedButton(onPressed: ()async{
                    String title = titleController.text.trim();
                    String desc = descController.text.trim();

                    await addNote(Note(title,desc), context);
                    Navigator.pop(context);
                    titleController.text = "";
                    descController.text = "";

                  }, child: Text("ADD")),
                ],
              ),
            ));
      },child: Icon(Icons.add),),
    );
  }
}
