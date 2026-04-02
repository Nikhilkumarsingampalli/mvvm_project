import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mvvm_project/viewmodels/auth_viewmodel.dart';

class SignupPage extends StatelessWidget {
  final nameController= TextEditingController();
  final emailController= TextEditingController();
  final passwordController=TextEditingController();
  @override
  Widget build(BuildContext context) {
     final vm= Provider.of<AuthViewmodel>(context);
     return Scaffold(
       body: Container(
         decoration: BoxDecoration(
           gradient: LinearGradient(
             colors: [Colors.purple, Colors.blue],
           ),
         ),
         child: Center(
           child: Container(
             width: 320,
             padding: EdgeInsets.all(20),
             decoration: BoxDecoration(
               color: Colors.white,
               borderRadius: BorderRadius.circular(20),
               boxShadow: [
                 BoxShadow(
                   color: Colors.black26,
                   blurRadius: 10,
                 )
               ],
             ),
             child: Column(
               mainAxisSize: MainAxisSize.min,
               children: [
                 Text("Sign Up",
                     style: TextStyle(
                         fontSize: 26,
                         fontWeight: FontWeight.bold
                     )),
                 SizedBox(height: 20),
                 TextField(
                   controller: nameController,
                   decoration: InputDecoration(
                     labelText: "Name",
                     border: OutlineInputBorder(),
                   ),
                 ),
                 SizedBox(height: 15),
                 TextField(
                   controller: emailController,
                   decoration: InputDecoration(
                     labelText: "Email",
                     border: OutlineInputBorder(),
                   ),
                 ),
                 SizedBox(height: 15),
                 TextField(
                   controller: passwordController,
                   obscureText: true,
                   decoration: InputDecoration(
                     labelText: "Password",
                     border: OutlineInputBorder(),
                   ),
                 ),
                 SizedBox(height: 20),
                 Container(
                   width: double.infinity,
                   decoration: BoxDecoration(
                     color: Colors.pink,
                     borderRadius: BorderRadius.circular(10),
                   ),
                   child: TextButton(
                     onPressed: (){
                       Provider.of<AuthViewmodel>(context,
                           listen:false).signup(
                           nameController.text,
                           emailController.text,
                           passwordController.text
                       );
                     },
                     child: Text("Sign Up",
                         style: TextStyle(color: Colors.white)),
                   ),
                 ),
                 SizedBox(height: 10),
                 Text(vm.message),
                 TextButton(
                   onPressed: (){
                     Navigator.pop(context);
                   },
                   child: Text("Back to Login"),
                 )
               ],
             ),
           ),
         ),
       ),
     );
  }
}








