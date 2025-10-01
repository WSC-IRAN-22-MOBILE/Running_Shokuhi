

import 'package:flutter/material.dart';
import 'package:todo_list_app/classes/db_helper.dart';
import 'package:todo_list_app/classes/widget_class.dart';

class AddtaskScreen extends StatefulWidget {
  static const String RouteName = "/addtask";
  const AddtaskScreen({super.key});

  @override
  State<AddtaskScreen> createState() => _AddtaskScreenState();
}

class _AddtaskScreenState extends State<AddtaskScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBr(title: "Add Task", Elev: 3.0, SHcolor: Color(0xFF1976D2)),
      body: AddTaskDB(),
    );
  }
}

class AddTaskDB extends StatefulWidget {
  const AddTaskDB({super.key});

  @override
  State<AddTaskDB> createState() => _AddTaskDBState();
}

class _AddTaskDBState extends State<AddTaskDB> {
  final TextEditingController _title = TextEditingController();
  final TextEditingController _description = TextEditingController();
  final TextEditingController _date = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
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
            const SizedBox(height: 20.0),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                child: const Text("Add Task"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF1976D2),
                  foregroundColor: Colors.white,
                  shadowColor: Color(0xFF1976D2),
                  elevation: 7.0,
                ),
                onPressed: () async {
                  if (_title.value.text == "" ||
                      _description.value.text == "" ||
                      _date.value.text == "") {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: const Text("Please Fill all Field"),
                        duration: Duration(seconds: 2),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }else{
                    Map<String , dynamic> task = {
                      'Title' : _title.value.text,
                      'Description' : _description.value.text,
                      'Date' : _date.value.text,
                    };
                    await DBHelper().InsertTask(task);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: const Text("Added Successfulyy"), backgroundColor: Colors.green,),
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
