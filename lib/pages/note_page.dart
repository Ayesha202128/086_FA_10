import 'package:demo/D_B/notes.dart';
import 'package:flutter/material.dart';

class NotePage extends StatefulWidget {
  
  const NotePage({super.key});
  
  @override
  State<NotePage> createState() => _NotePageState();
}

class _NotePageState extends State<NotePage> {
  final _noteController = TextEditingController();
  final notesdb =NotesDatabase();            //access paici notes databaee

  void addNewNotes(){
    showDialog(
    context: context,
    builder: (context)=>AlertDialog(     //alert dialog mane dialog box show korbe
      title: Text("Add new note"),
      content: TextField(
        controller:  _noteController,
      ),
      actions: [
        TextButton(onPressed: (){
          Navigator.pop(context);       //navigator.pop mane cancel hoye jabe context ta  
          _noteController.clear();         //note controller cole jabe 
        }, child: Text("Cancel")),        
        TextButton(onPressed: ()async{         //akn save er kaj
          try{
            final newNote = _noteController.text;
            await notesdb.createNotes(_noteController.text); //notesdb er acces pabo karon obj create korar jonoo
            
             if(mounted){
              
            ScaffoldMessenger.of(
              context,
              ).showSnackBar(SnackBar(content: Text("Insertion done")));
            }              
          }catch(e){
            if(mounted){
              
            ScaffoldMessenger.of(
              context,
              ).showSnackBar(SnackBar(content: Text("Error :$e")));
            }          
          }
        }, child: Text("Save")),
      ],
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Notes"),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: addNewNotes,child: Icon(Icons.add),),

    );
  }
}