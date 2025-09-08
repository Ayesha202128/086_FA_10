import 'package:demo/pages/note_page.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'sign_in.dart';
import 'sign_up.dart';

void main()async{                        // kaj pichone colte takbe and sob kaj ses holeo program teme takbe na

  
  //supabase initilization

  //await mane kuno kaj jodi load hoy database e tokon await program k bole kaj ses  na howa projonto opekka kore .ekta kaj ses hole than onno kaj e jaw 

  await Supabase.initialize(url:"https://ntycdtmuyzsymqbbkdwp.supabase.co",
   anonKey:"eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im50eWNkdG11eXpzeW1xYmJrZHdwIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTYzNjAwNTEsImV4cCI6MjA3MTkzNjA1MX0.rwFYZdaX3hfjhGK1AP2snkb34UXkn_mOFVtb4qEdUVg");
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: NotePage(),
      debugShowCheckedModeBanner: false,
      initialRoute: "/note_page",   //signin
      routes: {
        "/signin": (context) => const BackgroundWrapper(child: SignInPage()),
        "/signup": (context) => const BackgroundWrapper(child: SignUpPage()),
      },
    );
  }
}

// This widget gives background to all pages
class BackgroundWrapper extends StatelessWidget {
  final Widget child;
  const BackgroundWrapper({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(                      //  Flutter er basic layout
      body: Stack(                      //  ekta widget upor r ekta boshanu jay
        children: [
          // Background image
          Positioned.fill(              //pura screen jure background image bosanu
            child: Image.asset(
             'assets/background.png',
              fit: BoxFit.cover,        // image screen এর সাথে fit হবে।
            ),
          ),

          // Page content (Sign In or Sign Up)
          Positioned.fill(child: child),
        ],
      ),
    );
  }
}
