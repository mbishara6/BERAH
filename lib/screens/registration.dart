import 'package:flutter/material.dart';
import 'package:one_factor/screens/verification.dart';

class Registration extends StatelessWidget {
  const Registration({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text("Sign In"),
      ),
      body: SafeArea(
        child: SizedBox(
          width: double.infinity,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 16),
                  const Text(
                    "Register Account",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.05),
                  const SignUpForm(),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.05),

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
                          MaterialPageRoute(builder: (context)=>
                              Verification(),
                          ),);
                      },
                      child:Text("Register"),
                    ),),
                ],

              ),
            ),
          ),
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

