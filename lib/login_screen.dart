import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    // mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Welcome Back 👋',
                        style: GoogleFonts.splineSans(fontSize: 36),
                      ),
                    ],
                  ),
                  SizedBox(height: 5),
                  Text(
                    "Today is a new day.It's your day. You shape it. Sign to"
                    " start managing your projects.",
                    style: GoogleFonts.alata(fontSize: 23),
                  ),
                  SizedBox(height: 38),
                  Text('First Text field :${emailController.text}'),
                  SizedBox(height: 12),
                  Text('Second Text field:${passwordController.text} '),
                  SizedBox(height: 12),

                  Text('Email'),
                  TextFormField(
                    controller: emailController,
                    onChanged: (val) {
                      setState(() {});
                    },

                    decoration: InputDecoration(
                      // labelText: 'enter at least 8 words',
                      label: Text('Example@email.com'),
                      suffixIcon: Icon(Icons.email),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 10),
                  Text('Password'),
                  TextFormField(
                    controller: passwordController,
                    onChanged: (value) {
                      print(value);
                      setState(() {});
                    },
                    // enabled: false,
                    decoration: InputDecoration(
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Color(0xfffD4D7E3)),
                      ),
                      disabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.blue),
                      ),

                      focusedErrorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.green),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.red),
                      ),

                      hintText: 'at least 8 character',
                      suffixIcon: Icon(Icons.remove_red_eye),
                      // label: Text('At least 8 character'),
                      // border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 14),
                  Row(
                    // crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        'Forget Password?',
                        style: TextStyle(color: Color(0xfff1E4AE9)),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Container(
                    decoration: BoxDecoration(
                      color: Color(0xfff162D3A),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    height: 52,
                    width: 388,

                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        textAlign: TextAlign.center,
                        'Sign in',
                        style: GoogleFonts.roboto(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 30),
                  Row(
                    children: [
                      Expanded(
                        child: Divider(thickness: 1, color: Colors.grey),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: Text(
                          'Or',
                          style: GoogleFonts.roboto(fontSize: 16),
                        ),
                      ),

                      Expanded(
                        child: Divider(thickness: 1, color: Colors.grey),
                      ),
                    ],
                  ),
                  SizedBox(height: 24),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 50),
                    child: ListTile(
                      tileColor: Color(0xfffF3F9FA),
                      leading: Image.network(
                        'https://1000logos.net/wp-content/uploads/2016/11/New-Google-Logo.jpg',
                        height: 35,
                        width: 40,
                      ),

                      title: Text(
                        'Sign in with Google',
                        style: GoogleFonts.roboto(color: Color(0xfff313957)),
                      ),
                    ),
                  ),
                  SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 50),
                    child: ListTile(
                      title: Text(
                        'Sign in with Facebook',
                        style: GoogleFonts.roboto(color: Color(0xfff313957)),
                      ),
                      tileColor: Color(0xfffF3F9FA),
                      leading: Image.network(
                        'https://upload.wikimedia.org/wikipedia/commons/6/6c/Facebook_Logo_2023.png',
                        height: 35,
                        width: 40,
                      ),
                    ),
                  ),

                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Don\'t you have an account ?'),
                      Text('Sign up', style: TextStyle(color: Colors.blue)),
                    ],
                  ),
                  SizedBox(height: 16),
                  Center(
                    child: Text(
                      '@2026 ALL RIGHT RESERVED',
                      style: GoogleFonts.roboto(color: Color(0xfff959CB6)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
