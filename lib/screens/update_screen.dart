
import 'package:flutter/material.dart';
import 'package:todo_list_app/classes/db_helper.dart';
import 'package:todo_list_app/classes/widget_class.dart';

class UpdateScreen extends StatelessWidget {
  static const String RouteName = "/updatepage";
  const UpdateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBr(
        title: "UpdateScreen",
        Elev: 3.0,
        SHcolor: Color(0xFF1976D2),
      ),
      body: Updater(),
    );
  }
}

class Updater extends StatefulWidget {
  const Updater({super.key});

  @override
  State<Updater> createState() => _UpdaterState();
}

class _UpdaterState extends State<Updater> {
  @override
  Widget build(BuildContext context) {

    final data = ModalRoute.of(context)!.settings.arguments as Map<String , dynamic>;

    final TextEditingController _title = TextEditingController(text: data['Title']);
    final TextEditingController _description = TextEditingController(text: data['Description']);
    final TextEditingController _date = TextEditingController(text: data['Date']);

    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        children: <Widget>[
          TextField(
            controller: _title,
            decoration: InputDecoration(
              icon: Icon(Icons.title),
              hintText: "Title Job...",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15.0),
                borderSide: BorderSide(style: BorderStyle.solid),
              ),
            ),
          ),
          const SizedBox(height: 20.0),
          TextField(
            controller: _description,
            decoration: InputDecoration(
              icon: Icon(Icons.description),
              hintText: "Descriptions",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15.0),
              ),
            ),
          ),
          const SizedBox(height: 20.0),
          TextField(
            controller: _date,
            decoration: InputDecoration(
              icon: Icon(Icons.date_range),
              hintText: "Date",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15.0),
              ),
            ),
            onTap: () async {
              DateTime? pickedData = await showDatePicker(
                context: context,
                initialDate: DateTime.now(),
                firstDate: DateTime(2000),
                lastDate: DateTime(2100),
              );
              if (pickedData != null) {
                _date.text =
                    "${pickedData.day}-${pickedData.month}-${pickedData.year}";
              }
            },
          ),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
              child: const Text("Update"),
              onPressed: () async {
                if(_title.value.text == "" || _description.value.text == "" || _date.value.text == ""){
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: const Text("Please Fill All Field"), backgroundColor: Colors.red,),
                  );
                }else{
                  await DBHelper().updateTask(data['id'], {'Title' : _title.value.text , 'Description' : _description.value.text , 'Date' : _date.value.text});
                  Navigator.pop(context);
                }
              },
            ),
          )
        ],
      ),
    );
  }
}
