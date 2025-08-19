import 'package:flutter/material.dart';

class DashBoard extends StatelessWidget {
  const DashBoard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey,
      appBar: AppBar(
        titleSpacing: 5,
        centerTitle: true,
        title: Text("Dashboard"),
        backgroundColor: Colors.grey,
        elevation: 0,
      ),
     drawer: Drawer(
        child: Container(
          color: Colors.grey[500],
          height: 50,
          width: 100,
          child: ListView(
            children: [
              DrawerHeader(
                  child:Icon(
                      Icons.home_filled,
                    size: 35,
                    opticalSize: 12,
                  ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ListTile(
                  leading: Icon(Icons.person_2,
                  color: Colors.black,
                    size: 30,
                  ),
                  title: Text("Profile"),
                  onTap: (){},
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ListTile(
                  leading: Icon(Icons.logout_outlined,
                  color: Colors.black,
                    size: 30,
                  ),
                  title: Text("Logout"),
                  onTap: (){},

                ),
              ),

            ],
          ),
        ),
      ),

      body: SafeArea(
         top: true,
        bottom: true,
        child: Column(),

      ),
    );
  }
}
