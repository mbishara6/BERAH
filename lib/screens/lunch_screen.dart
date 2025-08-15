import 'package:flutter/material.dart';
import 'package:one_factor/screens/loginScreen.dart';
import 'package:one_factor/screens/registration.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Center(
        child: SizedBox(
          height: 300,
          width: 200,

          child: Column(children:[
            Text("BERAH 2FA",
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.w700,
              //  fontFamily: ,
              ),
            ),

            SizedBox(height: 10,),

            Text("Welcome to Berah 2FA",
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                //  fontFamily: ,
              ),
            ),

            SizedBox(height: 10,),

            Text("Login/Signup",
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w400,
                //  fontFamily: ,
              ),
            ),

            SizedBox(height: 10,),

            GestureDetector(
              child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(355,50),
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                      ),),
                onPressed: (){
                    Navigator.of(context).push(
                      MaterialPageRoute(
                          builder: (context)=> Registration()
                      )
                    );
                },
                child:Text("Register"),
              ),),

            SizedBox(height: 10,),

            GestureDetector(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(355,50),
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
                onPressed: (){
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (context)=>LoginScreen(),
                    ),

                  );

                },
                child:Text("Login"),
              ),),





          ],),
        ),
      ),
    );
  }
}

const authOutlineInputBorder = OutlineInputBorder(
    borderSide: BorderSide(color: Color(0xFF757575)),
    borderRadius: BorderRadius.all(Radius.circular(25)));


class SignUpForm extends StatelessWidget {
  const SignUpForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Form(
      child:Column(
          children: [
            TextFormField(
              onSaved: (name){},
              onChanged: (name){},
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                  hintText: "Enter your name",
                  labelText: "Name",
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                  hintStyle: const TextStyle(color: Color(0xFF757575)),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 16,
                  ),
                  suffix: Icon(Icons.mail),
                  border: authOutlineInputBorder,
                  enabledBorder: authOutlineInputBorder,
                  focusedBorder: authOutlineInputBorder.copyWith(
                      borderSide: const BorderSide(color: Color(0xFFFF7643)))),
            ),

            Padding(
              padding: EdgeInsets.symmetric(vertical: 15),
              child: TextFormField(
                onSaved: (name){},
                onChanged: (name){},
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                    hintText: "Enter your email",
                    labelText: "Email",
                    floatingLabelBehavior: FloatingLabelBehavior.always,
                    hintStyle: const TextStyle(color: Color(0xFF757575)),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 16,
                    ),
                    suffix: Icon(Icons.mail),
                    border: authOutlineInputBorder,
                    enabledBorder: authOutlineInputBorder,
                    focusedBorder: authOutlineInputBorder.copyWith(
                        borderSide: const BorderSide(color: Color(0xFFFF7643)))),
              ),
            ),
            Padding(padding: const EdgeInsets.symmetric(vertical: 15),
              child: TextFormField(
                onSaved: (password){},
                onChanged: (password) {},
                obscureText: true,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  hintText: "Enter your password ",
                  labelText: "password",
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                  hintStyle: const TextStyle(color: Color(0xFF757575)),
                  contentPadding: const EdgeInsets.symmetric(
                      horizontal: 23,
                      vertical:16
                  ),
                  suffix: Icon(Icons.lock),
                  border:  authOutlineInputBorder,
                  enabledBorder: authOutlineInputBorder,
                  focusedBorder:authOutlineInputBorder.copyWith(
                      borderSide:const BorderSide(color: Color(0xFFFF7643))
                  ),

                ),
              ),
            ),
            Padding(padding: const EdgeInsets.symmetric(vertical: 15),
              child: TextFormField(
                onSaved: (password){},
                onChanged: (password) {},
                obscureText: true,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  hintText: "Re-enter your password ",
                  labelText: "password",
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                  hintStyle: const TextStyle(color: Color(0xFF757575)),
                  contentPadding: const EdgeInsets.symmetric(
                      horizontal: 23,
                      vertical:16
                  ),
                  suffix: Icon(Icons.lock),
                  border:  authOutlineInputBorder,
                  enabledBorder: authOutlineInputBorder,
                  focusedBorder:authOutlineInputBorder.copyWith(
                      borderSide:const BorderSide(color: Color(0xFFFF7643))
                  ),
                ),
              ),
            )
          ]),
    );
  }
}

