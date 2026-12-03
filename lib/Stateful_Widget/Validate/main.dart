import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: true, home: LoginPage());
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<LoginPage> {

  final _form = GlobalKey<FormState>();

  final TextEditingController _usernamecontroller = TextEditingController();
  final TextEditingController _passwordcontroller = TextEditingController();

  bool isHide = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _form,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Welcome Back!",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              Text(
                "Login to your account",
                style: TextStyle(
                  fontWeight: FontWeight.w400,
                  color: Colors.grey.shade700,
                ),
              ),
              SizedBox(height: 20),
              Text(
                "Username",
                style: TextStyle(
                  color: Colors.blueAccent,
                  fontWeight: FontWeight.w500
                ),
              ),
              SizedBox(height: 5,),
              TextFormField(
                controller: _usernamecontroller,
                validator: (value) {
                  if(value!.isEmpty) {
                    return 'Please enter your username';
                  }
                  return null;
                },
                decoration: InputDecoration(
                  filled: true,
                  prefixIcon: Icon(
                    Icons.person,
                    color: Colors.blueAccent,
                    ),
                  hintText: "Username",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10)
                  )
                ),
              ),
              SizedBox(height: 10),
              Text(
                "Password",
                style: TextStyle(
                  color: Colors.blueAccent,
                  fontWeight: FontWeight.w500
                ),
              ),
              SizedBox(height: 5,),
              TextFormField(
                controller: _passwordcontroller,
                validator: (value){
                  if(value!.isEmpty) {
                    return 'Please enter your password';
                  }
                  return null;
                },
                obscureText: isHide,
                obscuringCharacter: "*",
                decoration: InputDecoration(
                  filled: true,
                  prefixIcon: Icon(
                    Icons.lock,
                    color: Colors.blueAccent,
                  ),
                  suffixIcon: IconButton(
                    onPressed: (){
                      setState(() {
                        isHide = !isHide;
                      });
                    },
                    icon: Icon(
                      isHide? Icons.visibility : Icons.visibility_off
                    )
                  ),
                  hintText: "Password",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10)
                  )
                ),
              ),
              SizedBox(height: 10,),
              Align(
                alignment: AlignmentGeometry.centerRight,
                child: Text(
                  "Forgot Password?",
                  style: TextStyle(color: Colors.blueAccent),
                ),
              ),
              SizedBox(height: 10,),
              SizedBox(
                width: double.infinity,
                height: 40,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor:const Color.fromARGB(255, 33, 62, 255),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)
                    )
                  ),
                  onPressed: (){
                    if(_form.currentState!.validate()) {}
                  },
                  child: Text('Login', style: TextStyle(color: Colors.white),)
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
