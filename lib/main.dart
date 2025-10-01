import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:todo_list_app/routes/routes.dart';
import 'package:todo_list_app/screens/mainpage_screen.dart';


void main()
{
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  runApp(MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        fontFamily: 'Robo',
        primaryColor: Color(0xFF1976D2),
        colorScheme: ColorScheme.fromSwatch().copyWith(
          secondary: Color(0xFFFFC107),
        ),
        scaffoldBackgroundColor: Color(0xFFE3F2FD),
        cardColor: Colors.white,
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Color(0xFF212121),),
        ),
      ),
      debugShowCheckedModeBanner: false,
      home: MainpageScreen(),
      routes: Routes,
    );
  }
}