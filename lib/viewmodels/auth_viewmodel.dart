import 'package:flutter/material.dart';

class AuthViewmodel extends  ChangeNotifier {
    String message =" ";
    String?_email;
    String?_password;
    String?_name;
     void login(String email, String password){
         if(email==_email&& password==_password ){
           message= "Login Successful";
        }
        else{
          message =" Invalid Credentials";
        }
        notifyListeners();
     }
      void signup( String name,String email, String password){
       _name=name;
       _email=email;
       _password=password;
         message ="Account Created Successfully";
         notifyListeners();
}

}
