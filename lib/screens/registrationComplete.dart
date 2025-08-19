import 'package:flutter/material.dart';
import 'package:one_factor/screens/dash_board.dart';


class RegistrationComplete extends StatelessWidget {
  const RegistrationComplete({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 200),
        child: ListView(
          children:[ Center(
            child: Column(
              children:[
                Container(
                  decoration: BoxDecoration(
                    color: Colors.black,
                    shape: BoxShape.circle,
                  ),
                  child: Padding(padding: EdgeInsetsGeometry.all(10),
                  child: Icon(Icons.check,
                  color: Colors.white,
                  size: 40,
                  opticalSize: 50,),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text("Success!",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 32,
                    letterSpacing: 0.25
                  ),),
                ),
                Text("Registration is complete",
                  style: TextStyle(
                      fontWeight: FontWeight.w200,
                      fontSize: 16,
                      letterSpacing: 0.25,
                  ),),

                Padding(
                  padding: const EdgeInsets.all(100.0),
                  child: ElevatedButton(
                    onPressed:(){
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (context)=>DashBoard())
                      );
                    },
                    style: ElevatedButton.styleFrom(
                        elevation: 0,
                        backgroundColor: Colors.black,
                        minimumSize:const Size(300,48),
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(15)),
                        )
                    ), child: const Text("Continue",
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,

                    ),),
                  ),
                ),
              ]
            ),
          ),
        ],),
      ),

    );
  }
}
