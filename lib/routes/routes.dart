import 'package:flutter/material.dart';
import 'package:todo_list_app/screens/addtask_screen.dart';
import 'package:todo_list_app/screens/mainpage_screen.dart';
import 'package:todo_list_app/screens/update_screen.dart';

final Map<String , WidgetBuilder> Routes = {

  MainpageScreen.RouteName : (BuildContext context) => MainpageScreen(),
  AddtaskScreen.RouteName : (BuildContext context) => AddtaskScreen(),
  UpdateScreen.RouteName : (BuildContext context) => UpdateScreen(),


};