import 'package:flutter/material.dart';

class TaskCard extends StatelessWidget {
  final String title;
  final String description;
  final String date;
  final VoidCallback onDelete;
  final VoidCallback onComplete;
  final VoidCallback onUpdate;


  const TaskCard({
    super.key,
    required this.title,
    required this.description,
    required this.date,
    required this.onDelete,
    required this.onComplete,
    required this.onUpdate,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 20.0,
      shadowColor: Colors.black45,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.0)),
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              title,
              style: const TextStyle(
                fontFamily: 'Robo',
                fontWeight: FontWeight.bold,
                color: Color(0xFF1976D2),
              ),
            ),
            const SizedBox(height: 8.0),
            Text(
              description,
              style: TextStyle(fontFamily: 'Robo', color: Colors.black87),
            ),
            const SizedBox(height: 8.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: <Widget>[
                const Icon(
                  Icons.calendar_today,
                  size: 16.0,
                  color: Colors.grey,
                ),
                const SizedBox(width: 4.0),
                Text(date, style: TextStyle(color: Colors.grey)),
              ],
            ),
            Row(
              children: <Widget>[
                IconButton(
                  onPressed: onDelete,
                  icon: Icon(Icons.delete, color: Colors.red, size: 22.0),
                  tooltip: "Delet Tasl",
                ),
                IconButton(
                  onPressed: onComplete,
                  icon: Icon(
                    Icons.check_circle,
                    color: Colors.green,
                    size: 22.0,
                  ),
                  tooltip: "Mark as Complete",
                ),
                IconButton(
                  onPressed: onUpdate,
                  icon: Icon(Icons.edit , color: Colors.amber,),
                  tooltip: "Update Task",
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class AppBr extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final double Elev;
  final Color SHcolor;

  const AppBr({
    super.key,
    required this.title,
    required this.Elev,
    required this.SHcolor,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(title: Text(title), elevation: Elev, shadowColor: SHcolor);
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
