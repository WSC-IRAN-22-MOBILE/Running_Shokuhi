import 'package:flutter/material.dart';
import 'package:todo_list_app/classes/db_helper.dart';
import 'package:todo_list_app/classes/widget_class.dart';

class MainpageScreen extends StatelessWidget {
  static const String RouteName = "/MainPage";
  const MainpageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBr(title: "ToDoList App", Elev: 3.0, SHcolor: Color(0xFF1976D2),),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blue,
              ),
              child: Text("Menu" , style: TextStyle(color: Colors.white , fontSize: 24.0),),
            ),
            ListTile(
              leading: Icon(Icons.home),
              title: const Text("Home"),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(Icons.exit_to_app),
              title: const Text("Exit"),
              onTap: () {},
            )
          ],
        ),
      ),
      body: MainPage(),
      floatingActionButton: FloatingActionButton(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(50.0),
        ),
        child: const Icon(Icons.add),
        elevation: 5.0,
        splashColor: Color.fromARGB(255, 98, 154, 210),
        onPressed: () {
          Navigator.pushNamed(context, "/addtask");
        },
      ),
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  List<Map<String , dynamic>> _tasks = [];

  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  Future<void> _loadTasks() async {
    final data = await DBHelper().getTask();
    setState(() {
      _tasks = data;
    });
  }


  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: _tasks.isEmpty
      ? const Center(child: Text("Tasks Is Empty"),)
      : RefreshIndicator(
        onRefresh: _loadTasks,
        child: ListView.builder(
          itemCount: _tasks.length,
          itemBuilder: (BuildContext context, index) {
            final task = _tasks[index];
            return TaskCard(
              title: task['Title'],
              description: task['Description'],
              date: task['Date'],
              onDelete: () async {
                final confirm = await showDialog<bool>(
                  context: context,
                  builder: (BuildContext content) {
                    return AlertDialog(
                      title: const Text("Are You Ok ?"),
                      content: const Text("Delete For Item"),
                      actions: [
                        TextButton(
                          child: const Text("Cancel"),
                          onPressed: () {
                            Navigator.pop(context , false);
                          },
                        ),
                        TextButton(
                          child: const Text("Ok"),
                          onPressed: () {
                            Navigator.pop(context , true);
                          },
                        ),
                      ],
                    );
                  }
                );
                if(confirm == true){
                  await DBHelper().deleteTaskById(task['id'],);
                  _loadTasks();
                }
              },
              onComplete: () async {
                final confirm = await showDialog<bool>(
                  context: context,
                  builder: (BuildContext context) {
                    return AlertDialog(
                      title: const Text("Finish Task ?"),
                      content: const Text("Nice!"),
                      actions: [
                        TextButton(
                          child: const Text("Cancel"),
                          onPressed: () {
                            Navigator.pop(context , false);
                          },
                        ),
                        TextButton(
                          child: const Text("Ok"),
                          onPressed: () {
                            Navigator.pop(context , true);
                          },
                        ),
                      ],
                    );
                  }
                );
                if(confirm == true){
                  await DBHelper().deleteTaskById(task['id'],);
                  _loadTasks();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: const Text("Completed"), backgroundColor: Colors.green,),
                  );
                }
              },
              onUpdate: () async {
                Navigator.pushNamed(context, "/updatepage" , arguments: {'id' : task['id'] , 'Title' : task['Title'] , 'Description' : task['Description'] , 'Date' : task['Date']});
              },
            );
          },
        ),
      )
    );
  }
}
