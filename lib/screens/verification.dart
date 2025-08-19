import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:one_factor/screens/registrationComplete.dart';

class Verification extends StatelessWidget {
  const Verification({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation:0,
        backgroundColor: Colors.white,
        title: Text("Security Verification",
        style: TextStyle(
          fontSize: 20,
          fontWeight:FontWeight.w700
        ),
        textAlign: TextAlign.center,
        ),),
      
      body: SafeArea(
          child: SizedBox(
            width: double.infinity,
            child: Padding(padding: const EdgeInsets.symmetric(
              horizontal: 16
            ),
            child: Column(
              crossAxisAlignment:CrossAxisAlignment.start,
                children:[
                  const SizedBox(height:40),
                  Padding(
                    padding: const EdgeInsets.only(left: 30),
                    child: const Text(
                      "Almost There",
                      style: TextStyle(
                        color:Colors.black,
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),

                  SizedBox(height: MediaQuery.of(context).size.height * 0.1,),
                  const OtpForm(),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.1,)
                ]),),),),
    
    );

  }
}
          const authOutlineInputBorder = OutlineInputBorder(
                borderSide: BorderSide(color: Color(0xFF757575)),
                     borderRadius: BorderRadius.all(Radius.circular(12)),
             );

class OtpForm extends StatelessWidget {
  const OtpForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Form(
        child: Column(
      children:[
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            SizedBox(
              height: 64,
              width: 64,
              child: TextFormField(
                onSaved: (pin){},
                onChanged: (pin){
                  if (pin.isNotEmpty){
                    FocusScope.of(context).nextFocus();
                  }
                },
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  LengthLimitingTextInputFormatter(1),
                  FilteringTextInputFormatter.digitsOnly,
                ],
                style: Theme.of(context).textTheme.titleLarge,
                textAlign: TextAlign.center,
                decoration: InputDecoration(
                  hintText: "0",
                  hintStyle: const TextStyle(color: Color(0xFF757575),),
                  border: authOutlineInputBorder,
                  enabledBorder: authOutlineInputBorder,
                  focusedBorder: authOutlineInputBorder.copyWith(borderSide: const BorderSide(
                    color: Color(0xFFFF7643),
                  ),),
                ),
              ),
            ),
            SizedBox(
              height: 64,
              width: 64,
              child: TextFormField(
                onSaved: (pin){},
                onChanged: (pin){
                  if (pin.isNotEmpty){
                    FocusScope.of(context).nextFocus();
                  }
                },
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  LengthLimitingTextInputFormatter(1),
                  FilteringTextInputFormatter.digitsOnly,
                ],
                style: Theme.of(context).textTheme.titleLarge,
                textAlign: TextAlign.center,
                decoration: InputDecoration(
                  hintText: "0",
                  hintStyle: const TextStyle(color: Color(0xFF757575),),
                  border: authOutlineInputBorder,
                  enabledBorder: authOutlineInputBorder,
                  focusedBorder: authOutlineInputBorder.copyWith(borderSide: const BorderSide(
                    color: Color(0xFFFF7643),
                  ),),
                ),
              ),),
            SizedBox(
              height: 64,
              width: 64,
              child: TextFormField(
                onSaved: (pin){},
                onChanged: (pin){
                  if (pin.isNotEmpty){
                    FocusScope.of(context).nextFocus();
                  }
                },
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  LengthLimitingTextInputFormatter(1),
                  FilteringTextInputFormatter.digitsOnly,
                ],
                style: Theme.of(context).textTheme.titleLarge,
                textAlign: TextAlign.center,
                decoration: InputDecoration(
                  hintText: "0",
                  hintStyle: const TextStyle(color: Color(0xFF757575),),
                  border: authOutlineInputBorder,
                  enabledBorder: authOutlineInputBorder,
                  focusedBorder: authOutlineInputBorder.copyWith(borderSide: const BorderSide(
                    color: Color(0xFFFF7643),
                  ),),
                ),
              ),),
            SizedBox(
              height: 64,
              width: 64,
              child: TextFormField(
                onSaved: (pin){},
                onChanged: (pin){
                  if (pin.isNotEmpty){
                    FocusScope.of(context).nextFocus();
                  }
                },
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  LengthLimitingTextInputFormatter(1),
                  FilteringTextInputFormatter.digitsOnly,
                ],
                style: Theme.of(context).textTheme.titleLarge,
                textAlign: TextAlign.center,
                decoration: InputDecoration(
                  hintText: "0",
                  hintStyle: const TextStyle(color: Color(0xFF757575),),
                  border: authOutlineInputBorder,
                  enabledBorder: authOutlineInputBorder,
                  focusedBorder: authOutlineInputBorder.copyWith(borderSide: const BorderSide(
                    color: Color(0xFFFF7643),
                  ),),
                ),
              ),),
          ],
        ),
        const SizedBox(height:30,),
        ElevatedButton(
            onPressed:(){
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context)=>RegistrationComplete()),
              );
            },
            style: ElevatedButton.styleFrom(
              elevation: 0,
              backgroundColor: Colors.black,
              minimumSize:const Size(double.infinity,48),
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(10)),
              )
            ), child: const Text("Verify",
        style: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w900,
          color: Colors.white,

        ),),
        ),
        const Padding(padding: EdgeInsetsGeometry.all(20),
        child:Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
          Text("Didn't receive code? Resend Again"),
            Padding(padding: EdgeInsets.all(10)),
            Text("Request new code in 00:30's "),
        ],),
        ),
      ]
    ));
  }
}

