import 'package:birdle/pages/PSignup.dart';
import 'package:flutter/material.dart';


class PLogin extends StatelessWidget{

    String _email="";
    String get email=>_email;
    set email (String value){
      _email=value;
    }

    String _password="";
    String get password=> _password;
    set password(String value){
      _password=value;
    }
     PLogin({super.key});




    @override
    Widget build(BuildContext context) {
      return Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [

                /// Image
                Container(
                  height: 200,
                  width: 200,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(""),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                /// Title
                const Text(
                  "Login",
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 30),

                /// Email
                TextFormField(
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    hintText: "Email",
                    prefixIcon: const Icon(Icons.email),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onChanged: (value) {
                    email = value;
                  },
                ),

                const SizedBox(height: 20),

                /// Password
                TextFormField(
                  obscureText: true,
                  decoration: InputDecoration(
                    hintText: "Password", // ✅ FIXED
                    prefixIcon: const Icon(Icons.lock),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onChanged: (value) {
                    _password = value;
                  },
                ),

                const SizedBox(height: 30),

                /// Button
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: login,
                    child: const Text("Login"),
                  ),
                ),
                const SizedBox(height: 30),

                SizedBox(width: double.infinity,
                height: 50,
                child:ElevatedButton(onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (context) => const Psignup(),
                    ),
                  );
                }
                    , child: const Text("Sign up")))
              ],
            ),
          ),
        ),
      );
    }
/*
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: null,
      body: Center(
        child:
        Column(mainAxisSize: MainAxisSize.min,children: [Container(height:200,width:200,decoration: BoxDecoration(image:DecorationImage(image: AssetImage("assets/test.png"),fit: BoxFit.cover,),),),],),
        Padding(padding: const EdgeInsets.all(24.0),
        child: Column(mainAxisSize:MainAxisSize.min,
        children: [const Text("Login",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),),
          const SizedBox(height: 30,),
          // Email
          TextFormField(keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              hintText: "Email",
              prefixIcon: const Icon(Icons.email),
              border:OutlineInputBorder(borderRadius: BorderRadius.circular(12),)
            ),
            onChanged: (value){email=value;},
          ),
          // Password
          const SizedBox(height: 20,),
          TextFormField(obscureText: true,
          decoration: InputDecoration(hintText: password,prefixIcon:const Icon(Icons.lock),border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),),onChanged: (value){_password=value;},),

          //Button login
          const SizedBox(height:30),
          SizedBox(width: double.infinity,height: 50,child:ElevatedButton(onPressed: login, child: const Text("login")),)
        ],),)

      ,),);
  }

 */
 void login(){
    print("the email is $_email password is $_password");
 }
}