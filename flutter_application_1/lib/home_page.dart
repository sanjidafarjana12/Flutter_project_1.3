import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
//import 'converter_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.flight,
            color: Color.fromARGB(255, 220, 213, 207)),
            const SizedBox(width: 8),
            Text(
              "TravelO",
              style: GoogleFonts.playwriteUsModern(
                fontSize: 25,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ],
        ),

        backgroundColor: const Color.fromARGB(255, 0, 0, 0),
        foregroundColor: Colors.white,

        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {},
          ),
        ],
      ),

   
      body: SingleChildScrollView(
        child: Column(
          children: [

            Image.asset(
              "assets/images/download.png",
              width: double.infinity,
              height: 200,
              fit: BoxFit.cover,
            ),



            Image.network(
              "https://images.pexels.com/photos/731217/pexels-photo-731217.jpeg?cs=srgb&dl=pexels-sheila-731217.jpg&fm=jpg",
              height: 700,
              width: 500,
            ),



            Center(
              child: Container(
                padding: const EdgeInsets.all(20),
                margin: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Colors.yellowAccent,
                      Colors.orangeAccent,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: const [
                    BoxShadow(
                      color: Color.fromARGB(66, 2, 17, 90),
                      blurRadius: 6,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),


                child: const Text(
                  "Find Flights, Hotels, Visa & Holidays",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color.fromARGB(255, 8, 0, 0),
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        onPressed: () {},
        child: const Icon(Icons.add),
      ),

      drawer: NavigationDrawer(
        children: [
          Container(
            margin: const EdgeInsets.all(12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 0, 0, 0),
              borderRadius: BorderRadius.circular(16),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 6,
                  offset: Offset(0, 3),
                )
              ],
            ),



            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Hello, Traveler",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  "Get exclusive deals & plan your trips!",
                  style: TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.yellowAccent,
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () {},
                  child: const Text("Sign In"),
                ),
              ],
            ),
          ),

          ExpansionTile(
            leading: const Icon(Icons.flight),
            title: const Text("Flight"),
            children: [
              ListTile(title: const Text("Airlines"), onTap: () {}),
              ListTile(title: const Text("Routes"), onTap: () {}),
            ],
          ),

          ExpansionTile(
            leading: const Icon(Icons.bed),
            title: const Text("Hotel"),
            children: [
              ListTile(title: const Text("Rooms"), onTap: () {}),
              ListTile(title: const Text("Booking"), onTap: () {}),
            ],
          ),

          ExpansionTile(
            leading: const Icon(Icons.pin_invoke_rounded),
            title: const Text("Visa"),
            children: [
              ListTile(title: const Text("Apply Visa"), onTap: () {}),
              ListTile(title: const Text("Visa Status"), onTap: () {}),
            ],
          ),

          ExpansionTile(
            leading: const Icon(Icons.car_rental),
            title: const Text("Transport"),
            children: [
              ListTile(title: const Text("Car"), onTap: () {}),
              ListTile(title: const Text("Bike"), onTap: () {}),
              ListTile(title: const Text("Boat"), onTap: () {}),
            ],
          ),

          ListTile(
            leading: const Icon(Icons.phone),
            title: const Text("Contact"),
            onTap: () {},
          ),

          ListTile(
            leading: const Icon(Icons.outlined_flag_sharp),
            title: const Text("Others"),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}