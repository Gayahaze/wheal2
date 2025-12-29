import 'package:flutter/material.dart';
import 'package:project_app/Customer.dart';
import 'package:project_app/Employee.dart';
import 'package:project_app/Manager.dart';
import 'Register.dart';
import 'dart:ui';

class RollsRoyce extends StatelessWidget {
  final String status;
  const RollsRoyce({super.key, required this.status});

  final List<Map<String, String>> cars = const [
    {
      'image': 'assets/images/silver.png',
      'name': 'Rolls-Royce Silver Shadow',
      'description': 'Luxury grand tourer with elegant design',
    },
    {
      'image': 'assets/images/dawn.png',
      'name': 'Rolls-Royce Dawn',
      'description': 'Refined luxury with modern technology',
    },
    {
      'image': 'assets/images/ghost.png',
      'name': 'Rolls-Royce Ghost',
      'description': 'Ultimate luxury sedan with comfort focus',
    },
    {
      'image': 'assets/images/phantom.png',
      'name': 'Rolls-Royce Phantom',
      'description': 'Ultimate luxury sedan with comfort focus',
    },
    {
      'image': 'assets/images/cullinan.png',
      'name': 'Rolls-Royce Cullinan',
      'description': 'Ultimate luxury sedan with comfort focus',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () {
            if (status == 'Register') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Register()),
              );
              return;
            } else if (status == 'Customer') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const CustomerSign()),
              );
            } else if (status == 'Employee') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Employeesignin()),
              );
            } else {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const ManagerSign()),
              );
            }
          },
        ),

        backgroundColor: Colors.black,
        title: Row(
          children: [
            Image.asset('assets/images/RollsRoyce.png', height: 60, width: 60),
            const SizedBox(width: 10),
            const Text(
              'Rolls Royce',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/rollsback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: cars.length,
            itemBuilder: (context, index) {
              final car = cars[index];
              return InkWell(
                onTap: () {
                  String model = car['name']!;
                  if (model == 'Rolls-Royce Silver Shadow') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Rolls-Royce Silver Shadow\n'
                              'available: Yes\n'
                              'price per day: 12000 ₪ perday\n'
                              'colors: Black, White, Grey\n'
                              'fuel capacity: 65L\n'
                              'top speed: 230 km/h',
                          carimage: 'assets/images/silver.png',
                          images: [
                            'assets/images/silverin.png',
                            'assets/images/silverback.png',
                            'assets/images/silverside.png',
                          ],
                          brand: 'assets/images/RollsRoyce.png',
                          name: 'Rolls Royce',
                          background: 'assets/images/rollsback.png',
                          car: 'Rolls Royce',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Rolls-Royce Dawn') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Rolls-Royce Dawn\n'
                              'available: Yes\n'
                              'price per day: 15000 ₪ perday\n'
                              'colors: Blue, White, Black\n'
                              'fuel capacity: 70L\n'
                              'top speed: 250 km/h',
                          carimage: 'assets/images/dawn.png',
                          images: [
                            'assets/images/dawnin.png',
                            'assets/images/dawnback.png',
                            'assets/images/dawnside.png',
                          ],
                          brand: 'assets/images/RollsRoyce.png',
                          name: 'Rolls Royce',
                          background: 'assets/images/rollsback.png',
                          car: "Rolls Royce",
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Rolls-Royce Ghost') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Rolls-Royce Ghost\n'
                              'available: Yes\n'
                              'price per day: 18000 ₪ perday\n'
                              'colors: Black, Silver, White\n'
                              'fuel capacity: 75L\n'
                              'top speed: 240 km/h',
                          carimage: 'assets/images/ghost.png',
                          images: [
                            'assets/images/ghostin.png',
                            'assets/images/ghostback.png',
                            'assets/images/ghostside.png',
                          ],
                          brand: 'assets/images/RollsRoyce.png',
                          name: 'Rolls Royce',
                          background: 'assets/images/rollsback.png',
                          car: "Rolls Royce",
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Rolls-Royce Phantom') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Rolls-Royce Phantom\n'
                              'available: Yes\n'
                              'price per day: 25000 ₪ perday\n'
                              'colors: Black, White, Grey\n'
                              'fuel capacity: 80L\n'
                              'top speed: 230 km/h',
                          carimage: 'assets/images/phantom.png',
                          images: [
                            'assets/images/phantomin.png',
                            'assets/images/phantomback.png',
                            'assets/images/phantomside.png',
                          ],
                          brand: 'assets/images/RollsRoyce.png',
                          name: 'Rolls Royce',
                          background: 'assets/images/rollsback.png',
                          car: "Rolls Royce",
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Rolls-Royce Cullinan') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Rolls-Royce Cullinan\n'
                              'available: Yes\n'
                              'price per day: 22000 ₪ perday\n'
                              'colors: Black, White, Blue\n'
                              'fuel capacity: 85L\n'
                              'top speed: 250 km/h',
                          carimage: 'assets/images/cullinan.png',
                          images: [
                            'assets/images/Cullinanin.png',
                            'assets/images/Cullinanback.png',
                            'assets/images/Cullinanside.png',
                          ],
                          brand: 'assets/images/RollsRoyce.png',
                          name: 'Rolls Royce',
                          background: 'assets/images/rollsback.png',
                          car: "Rolls Royce",
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  }
                },
                child: Container(
                  height: 220,
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.asset(car['image']!, fit: BoxFit.cover),
                        ),
                      ),
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.5),
                              ],
                            ),
                          ),
                        ),
                      ),

                      Positioned(
                        bottom: 12,
                        left: 12,
                        right: 12,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              car['name']!,
                              style: const TextStyle(
                                fontSize: 22,
                                fontFamily: 'Times New Roman',
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                shadows: [
                                  Shadow(
                                    color: Colors.black87,
                                    offset: Offset(1, 1),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              car['description']!,
                              style: const TextStyle(
                                fontSize: 16,
                                fontFamily: 'Times New Roman',
                                fontStyle: FontStyle.italic,
                                color: Colors.white70,
                                shadows: [
                                  Shadow(
                                    color: Colors.black54,
                                    offset: Offset(1, 1),
                                    blurRadius: 3,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 2),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class BMW extends StatelessWidget {
  final String status;
  const BMW({super.key, required this.status});

  final List<Map<String, String>> cars = const [
    {
      'image': 'assets/images/bmwx6.png',
      'name': 'BMW X6',
      'description': 'Stylish luxury SUV',
      'price': '1200 ₪/day',
    },
    {
      'image': 'assets/images/bmwm4.png',
      'name': 'BMW M4',
      'description': 'Sporty coupe with power',
      'price': '1500 ₪/day',
    },
    {
      'image': 'assets/images/bmwz4.png',
      'name': 'BMW Z4',
      'description': 'Convertible roadster',
      'price': '1300 ₪/day',
    },
    {
      'image': 'assets/images/bmwx3.png',
      'name': 'BMW X3',
      'description': 'Comfortable mid-size SUV',
    },
    {
      'image': 'assets/images/bmwi8.png',
      'name': 'BMW i8',
      'description': 'Futuristic hybrid sports car',
    },
    {
      'image': 'assets/images/bmwx7.png',
      'name': 'BMW X7',
      'description': 'Large luxury SUV',
    },
    {
      'image': 'assets/images/bmw7.png',
      'name': 'BMW 7 Series',
      'description': 'Luxury sedan with style',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () {
            if (status == 'Register') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Register()),
              );
              return;
            } else if (status == 'Customer') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const CustomerSign()),
              );
            } else if (status == 'Employee') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Employeesignin()),
              );
            } else {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const ManagerSign()),
              );
            }
          },
        ),

        backgroundColor: Colors.black,
        title: Row(
          children: [
            Image.asset('assets/images/bmw.png', height: 60, width: 60),
            const SizedBox(width: 10),
            const Text(
              'BMW',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/bmwback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: cars.length,
            itemBuilder: (context, index) {
              final car = cars[index];
              return InkWell(
                onTap: () {
                  String model = car['name']!;
                  if (model == 'BMW X6') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: BMW X6\n'
                              'available: Yes\n'
                              'price per day: 1200 ₪ perday\n'
                              'colors: Black, White, Blue\n'
                              'fuel capacity: 70L\n'
                              'top speed: 240 km/h',
                          carimage: 'assets/images/bmwx6.png',
                          images: [
                            'assets/images/bmwx6in.png',
                            'assets/images/bmwx6back.png',
                            'assets/images/bmwx6side.png',
                          ],
                          brand: 'assets/images/bmw.png',
                          name: 'BMW',
                          background: 'assets/images/bmwback.png',
                          car: 'BMW',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'BMW M4') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: BMW M4\n'
                              'available: Yes\n'
                              'price per day: 1500 ₪ perday\n'
                              'colors: Red, Black, White\n'
                              'fuel capacity: 65L\n'
                              'top speed: 250 km/h',
                          carimage: 'assets/images/bmwm4.png',
                          images: [
                            'assets/images/bmwm4in.png',
                            'assets/images/bmwm4back.png',
                            'assets/images/bmwm4side.png',
                          ],
                          brand: 'assets/images/bmw.png',
                          name: 'BMW',
                          background: 'assets/images/bmwback.png',
                          car: "BMW",
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'BMW Z4') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: BMW Z4\n'
                              'available: Yes\n'
                              'price per day: 1300 ₪ perday\n'
                              'colors: Blue, White, Black\n'
                              'fuel capacity: 60L\n'
                              'top speed: 240 km/h',
                          carimage: 'assets/images/bmwz4.png',
                          images: [
                            'assets/images/bmwz4in.png',
                            'assets/images/bmwz4back.png',
                            'assets/images/bmwz4side.png',
                          ],
                          brand: 'assets/images/bmw.png',
                          name: 'BMW',
                          background: 'assets/images/bmwback.png',
                          car: "BMW",
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'BMW X3') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: BMW X3\n'
                              'available: Yes\n'
                              'price per day: 900 ₪ perday\n'
                              'colors: Black, White, Grey\n'
                              'fuel capacity: 65L\n'
                              'top speed: 230 km/h',
                          carimage: 'assets/images/bmwx3.png',
                          images: [
                            'assets/images/bmwx3in.png',
                            'assets/images/bmwx3back.png',
                            'assets/images/bmwx3side.png',
                          ],
                          brand: 'assets/images/bmw.png',
                          name: 'BMW',
                          background: 'assets/images/bmwback.png',
                          car: "BMW",
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'BMW i8') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: BMW i8\n'
                              'available: Yes\n'
                              'price per day: 2000 ₪ perday\n'
                              'colors: White, Black, Silver\n'
                              'fuel capacity: 42L\n'
                              'top speed: 250 km/h',
                          carimage: 'assets/images/bmwi8.png',
                          images: [
                            'assets/images/bmwi8in.png',
                            'assets/images/bmwi8back.png',
                            'assets/images/bmwi8side.png',
                          ],
                          brand: 'assets/images/bmw.png',
                          name: 'BMW',
                          background: 'assets/images/bmwback.png',
                          car: "BMW",
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'BMW X7') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: BMW X7\n'
                              'available: Yes\n'
                              'price per day: 1600 ₪ perday\n'
                              'colors: Black, White, Blue\n'
                              'fuel capacity: 83L\n'
                              'top speed: 245 km/h',
                          carimage: 'assets/images/bmwx7.png',
                          images: [
                            'assets/images/bmwx7in.png',
                            'assets/images/bmwx7back.png',
                            'assets/images/bmwx7side.png',
                          ],
                          brand: 'assets/images/bmw.png',
                          name: 'BMW',
                          background: 'assets/images/bmwback.png',
                          car: "BMW",
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'BMW 7 Series') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: BMW 7 Series\n'
                              'available: Yes\n'
                              'price per day: 1400 ₪ perday\n'
                              'colors: Black, White, Grey\n'
                              'fuel capacity: 78L\n'
                              'top speed: 250 km/h',
                          carimage: 'assets/images/bmw7.png',
                          images: [
                            'assets/images/bmw7in.png',
                            'assets/images/bmw7back.png',
                            'assets/images/bmw7side.png',
                          ],
                          brand: 'assets/images/bmw.png',
                          name: 'BMW',
                          background: 'assets/images/bmwback.png',
                          car: "BMW",
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  }
                },

                child: Container(
                  height: 220,
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.asset(car['image']!, fit: BoxFit.cover),
                        ),
                      ),
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.5),
                              ],
                            ),
                          ),
                        ),
                      ),

                      Positioned(
                        bottom: 12,
                        left: 12,
                        right: 12,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              car['name']!,
                              style: const TextStyle(
                                fontSize: 22,
                                fontFamily: 'Times New Roman',
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                shadows: [
                                  Shadow(
                                    color: Colors.black87,
                                    offset: Offset(1, 1),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              car['description']!,
                              style: const TextStyle(
                                fontSize: 16,
                                fontFamily: 'Times New Roman',
                                fontStyle: FontStyle.italic,
                                color: Colors.white70,
                                shadows: [
                                  Shadow(
                                    color: Colors.black54,
                                    offset: Offset(1, 1),
                                    blurRadius: 3,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 2),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class Maserati extends StatelessWidget {
  final String status;
  const Maserati({super.key, required this.status});

  final List<Map<String, String>> cars = const [
    {
      'image': 'assets/images/ghibli.png',
      'name': 'Maserati Ghibli',
      'description': 'Luxury sedan with stylish design',
    },
    {
      'image': 'assets/images/levante.png',
      'name': 'Maserati Levante',
      'description': 'Mid-size luxury SUV with comfort',
    },
    {
      'image': 'assets/images/quattroporte.png',
      'name': 'Maserati Quattroporte',
      'description': 'Full-size sedan with premium features',
    },
    {
      'image': 'assets/images/granCabrio.png',
      'name': 'Maserati GranCabrio',
      'description': 'Convertible grand tourer for style and speed',
    },
    {
      'image': 'assets/images/alfieri.png',
      'name': 'Maserati Alfieri',
      'description': 'Sports coupe with futuristic design',
    },
    {
      'image': 'assets/images/merak.png',
      'name': 'Maserati Merak',
      'description': 'Classic sports car with luxury touch',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back), // add the icon here
          color: const Color.fromARGB(210, 136, 132, 132),
           onPressed: () {
            if (status == 'Register') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Register()),
              );
              return;
            } else if (status == 'Customer') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const CustomerSign()),
              );
            } else if (status == 'Employee') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Employeesignin()),
              );
            } else {
                Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const ManagerSign()),
              );
            }
          },
        ),

        backgroundColor: Colors.black,
        title: Row(
          children: [
            Image.asset('assets/images/maserati.png', height: 60, width: 60),
            const SizedBox(width: 10),
            const Text(
              'Maserati',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/maseratiback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: cars.length,
            itemBuilder: (context, index) {
              final car = cars[index];
              return InkWell(
                onTap: () {
                  String model = car['name']!;
                  if (model == 'Maserati Ghibli') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Maserati Ghibli\n'
                              'available: Yes\n'
                              'price per day: 1200 ₪ perday\n'
                              'colors: Black, White, Blue\n'
                              'fuel capacity: 70L\n'
                              'top speed: 240 km/h',
                          carimage: 'assets/images/ghibli.png',
                          images: [
                            'assets/images/ghibliin.png',
                            'assets/images/ghiblback.png',
                            'assets/images/ghibliside.png',
                          ],
                          brand: 'assets/images/maserati.png',
                          name: 'Maserati',
                          background: 'assets/images/maseratiback.png',
                          car: 'Maserati',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Maserati Levante') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Maserati Levante\n'
                              'available: Yes\n'
                              'price per day: 1400 ₪ perday\n'
                              'colors: Red, Black, White\n'
                              'fuel capacity: 65L\n'
                              'top speed: 250 km/h',
                          carimage: 'assets/images/levante.png',
                          images: [
                            'assets/images/levantein.png',
                            'assets/images/levanteback.png',
                            'assets/images/levanteside.png',
                          ],
                          brand: 'assets/images/maserati.png',
                          name: 'Maserati',
                          background: 'assets/images/maseratiback.png',
                          car: "Maserati",
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Maserati Quattroporte') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Maserati Quattroporte\n'
                              'available: Yes\n'
                              'price per day: 1800 ₪ perday\n'
                              'colors: Blue, White, Black\n'
                              'fuel capacity: 60L\n'
                              'top speed: 240 km/h',
                          carimage: 'assets/images/quattroporte.png',
                          images: [
                            'assets/images/quattroportein.png',
                            'assets/images/quattroporteback.png',
                            'assets/images/quattroporteside.png',
                          ],
                          brand: 'assets/images/maserati.png',
                          name: 'Maserati',
                          background: 'assets/images/maseratiback.png',
                          car: "Maserati",
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Maserati GranCabrio') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Maserati GranCabrio\n'
                              'available: Yes\n'
                              'price per day: 2200 ₪ perday\n'
                              'colors: Black, White, Grey\n'
                              'fuel capacity: 65L\n'
                              'top speed: 230 km/h',
                          carimage: 'assets/images/granCabrio.png',
                          images: [
                            'assets/images/granCabrioin.png',
                            'assets/images/granCabrioback.png',
                            'assets/images/granCabrioside.png',
                          ],
                          brand: 'assets/images/maserati.png',
                          name: 'Maserati',
                          background: 'assets/images/maseratiback.png',
                          car: "Maserati",
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Maserati Alfieri') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Maserati Alfieri\n'
                              'available: Yes\n'
                              'price per day: 3500 ₪ perday\n'
                              'colors: Black, White, Silver\n'
                              'fuel capacity: 42L\n'
                              'top speed: 250 km/h',
                          carimage: 'assets/images/alfieri.png',
                          images: [
                            'assets/images/alfieriin.png',
                            'assets/images/alfieriback.png',
                            'assets/images/alfieriside.png',
                          ],
                          brand: 'assets/images/maserati.png',
                          name: 'Maserati',
                          background: 'assets/images/maseratiback.png',
                          car: "Maserati",
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Maserati Merak') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Maserati Merak\n'
                              'available: Yes\n'
                              'price per day: 2000 ₪ perday\n'
                              'colors: Black, White, Grey\n'
                              'fuel capacity: 70L\n'
                              'top speed: 240 km/h',
                          carimage: 'assets/images/merak.png',
                          images: [
                            'assets/images/merakin.png',
                            'assets/images/merakback.png',
                            'assets/images/merakside.png',
                          ],
                          brand: 'assets/images/maserati.png',
                          name: 'Maserati',
                          background: 'assets/images/maseratiback.png',
                          car: "Maserati",
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  }
                },

                child: Container(
                  height: 220,
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.asset(car['image']!, fit: BoxFit.cover),
                        ),
                      ),
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.5),
                              ],
                            ),
                          ),
                        ),
                      ),
                      // Text info
                      Positioned(
                        bottom: 12,
                        left: 12,
                        right: 12,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              car['name']!,
                              style: const TextStyle(
                                fontSize: 22,
                                fontFamily: 'Times New Roman',
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                shadows: [
                                  Shadow(
                                    color: Colors.black87,
                                    offset: Offset(1, 1),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              car['description']!,
                              style: const TextStyle(
                                fontSize: 16,
                                fontFamily: 'Times New Roman',
                                fontStyle: FontStyle.italic,
                                color: Colors.white70,
                                shadows: [
                                  Shadow(
                                    color: Colors.black54,
                                    offset: Offset(1, 1),
                                    blurRadius: 3,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 2),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class RangeRover extends StatelessWidget {
  final String status;
  const RangeRover({super.key, required this.status});
  final List<Map<String, String>> cars = const [
    {
      'image': 'assets/images/sport.png',
      'name': 'Range Rover Sport',
      'description': 'Luxury SUV with sporty style',
      'price': '1200 ₪/day',
    },
    {
      'image': 'assets/images/velar.png',
      'name': 'Range Rover Velar',
      'description': 'Sleek mid-size SUV',
      'price': '1400 ₪/day',
    },
    {
      'image': 'assets/images/evoque.png',
      'name': 'Range Rover Evoque',
      'description': 'Compact SUV with modern design',
      'price': '1100 ₪/day',
    },
    {
      'image': 'assets/images/SVR.png',
      'name': 'Range Rover SVR',
      'description': 'High-performance SUV',
      'price': '2500 ₪/day',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () {
            if (status == 'Register') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Register()),
              );
              return;
            } else if (status == 'Customer') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const CustomerSign()),
              );
            } else if (status == 'Employee') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Employeesignin()),
              );
            } else {
                Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const ManagerSign()),
              );
            }
          },
        ),

        backgroundColor: Colors.black,
        title: Row(
          children: [
            Image.asset('assets/images/rangrover.png', height: 60, width: 60),
            const SizedBox(width: 10),
            const Text(
              'Range Rover',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/rangback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: cars.length,
            itemBuilder: (context, index) {
              final car = cars[index];
              return InkWell(
                onTap: () {
                  String model = car['name']!;
                  if (model == 'Range Rover Sport') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Range Rover Sport\n'
                              'available: Yes\n'
                              'price per day: 1200 ₪ perday\n'
                              'colors: Black, White, Blue\n'
                              'fuel capacity: 85L\n'
                              'top speed: 225 km/h',
                          carimage: 'assets/images/sport.png',
                          images: [
                            'assets/images/sportin.png',
                            'assets/images/sportback.png',
                            'assets/images/sportside.png',
                          ],
                          brand: 'assets/images/rangrover.png',
                          name: 'Range Rover',
                          background: 'assets/images/rangback.png',
                          car: 'Range Rover',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Range Rover Velar') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Range Rover Velar\n'
                              'available: Yes\n'
                              'price per day: 1400 ₪ perday\n'
                              'colors: Red, Black, White\n'
                              'fuel capacity: 80L\n'
                              'top speed: 240 km/h',
                          carimage: 'assets/images/velar.png',
                          images: [
                            'assets/images/velarin.png',
                            'assets/images/velarback.png',
                            'assets/images/velarside.png',
                          ],
                          brand: 'assets/images/rangrover.png',
                          name: 'Range Rover',
                          background: 'assets/images/rangback.png',
                          car: "Range Rover",
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Range Rover Evoque') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Range Rover Evoque\n'
                              'available: Yes\n'
                              'price per day: 1100 ₪ perday\n'
                              'colors: Blue, White, Black\n'
                              'fuel capacity: 70L\n'
                              'top speed: 210 km/h',
                          carimage: 'assets/images/evoque.png',
                          images: [
                            'assets/images/evoquein.png',
                            'assets/images/evoqueback.png',
                            'assets/images/evoqueside.png',
                          ],
                          brand: 'assets/images/rangrover.png',
                          name: 'Range Rover',
                          background: 'assets/images/rangback.png',
                          car: "Range Rover",
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Range Rover SVR') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Range Rover SVR\n'
                              'available: Yes\n'
                              'price per day: 2500 ₪ perday\n'
                              'colors: Black, White, Grey\n'
                              'fuel capacity: 85L\n'
                              'top speed: 280 km/h',
                          carimage: 'assets/images/SVR.png',
                          images: [
                            'assets/images/svrin.png',
                            'assets/images/svrback.png',
                            'assets/images/svrside.png',
                          ],
                          brand: 'assets/images/rangrover.png',
                          name: 'Range Rover',
                          background: 'assets/images/rangback.png',
                          car: "Range Rover",
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  }
                },
                child: Container(
                  height: 220,
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.asset(car['image']!, fit: BoxFit.cover),
                        ),
                      ),
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.5),
                              ],
                            ),
                          ),
                        ),
                      ),
                      // Text info
                      Positioned(
                        bottom: 12,
                        left: 12,
                        right: 12,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              car['name']!,
                              style: const TextStyle(
                                fontSize: 22,
                                fontFamily: 'Times New Roman',
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                shadows: [
                                  Shadow(
                                    color: Colors.black87,
                                    offset: Offset(1, 1),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              car['description']!,
                              style: const TextStyle(
                                fontSize: 16,
                                fontFamily: 'Times New Roman',
                                fontStyle: FontStyle.italic,
                                color: Colors.white70,
                                shadows: [
                                  Shadow(
                                    color: Colors.black54,
                                    offset: Offset(1, 1),
                                    blurRadius: 3,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 2),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class Lamborghini extends StatelessWidget {
  final String status;
  const Lamborghini({super.key, required this.status});
  final List<Map<String, String>> cars = const [
    {
      'image': 'assets/images/aventador.png',
      'name': 'Lamborghini Aventador',
      'description': 'Supercar with V12 engine',
      'price': '5000 ₪/day',
    },
    {
      'image': 'assets/images/huracan.png',
      'name': 'Lamborghini Huracán',
      'description': 'Sporty coupe with V10 engine',
      'price': '4500 ₪/day',
    },
    {
      'image': 'assets/images/urus.png',
      'name': 'Lamborghini Urus',
      'description': 'Luxury SUV with high speed',
    },
    {
      'image': 'assets/images/gallardo.png',
      'name': 'Lamborghini Gallardo',
      'description': 'Classic V10 supercar',
    },
    {
      'image': 'assets/images/sian.png',
      'name': 'Lamborghini Sián',
      'description': 'Hybrid supercar with futuristic design',
    },
    {
      'image': 'assets/images/murcielago.png',
      'name': 'Lamborghini Murciélago',
      'description': 'Iconic V12 supercar',
    },
    {
      'image': 'assets/images/reventon.png',
      'name': 'Lamborghini Reventón',
      'description': 'Limited edition supercar',
    },
    {
      'image': 'assets/images/centenario.png',
      'name': 'Lamborghini Centenario',
      'description': 'V12 supercar, limited edition',
    },
    {
      'image': 'assets/images/diablo.png',
      'name': 'Lamborghini Diablo',
      'description': 'Classic 90s V12 supercar',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () {
            if (status == 'Register') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Register()),
              );
              return;
            } else if (status == 'Customer') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const CustomerSign()),
              );
            } else if (status == 'Employee') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Employeesignin()),
              );
            } else {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const ManagerSign()),
              );
            }
          },
        ),

        backgroundColor: Colors.black,
        title: Row(
          children: [
            Image.asset('assets/images/lamp.png', height: 60, width: 60),
            const SizedBox(width: 10),
            const Text(
              'Lamborghini',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/lamboback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: cars.length,
            itemBuilder: (context, index) {
              final car = cars[index];
              return InkWell(
                onTap: () {
                  String model = car['name']!;
                  if (model == 'Lamborghini Aventador') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Lamborghini Aventador\n'
                              'available: Yes\n'
                              'price per day: 5000 ₪ perday\n'
                              'colors: Yellow, Black, White\n'
                              'fuel capacity: 78L\n'
                              'top speed: 350 km/h',
                          carimage: 'assets/images/aventador.png',
                          images: [
                            'assets/images/aventadorin.png',
                            'assets/images/aventadorback.png',
                            'assets/images/aventadorside.png',
                          ],
                          brand: 'assets/images/lamp.png',
                          name: 'Lamborghini',
                          background: 'assets/images/lamboback.png',
                          car: 'Lamborghini',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Lamborghini Huracán') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Lamborghini Huracán\n'
                              'available: Yes\n'
                              'price per day: 4500 ₪ perday\n'
                              'colors: Green, Black, White\n'
                              'fuel capacity: 64L\n'
                              'top speed: 325 km/h',
                          carimage: 'assets/images/huracan.png',
                          images: [
                            'assets/images/huracanin.png',
                            'assets/images/huracanback.png',
                            'assets/images/huracanside.png',
                          ],
                          brand: 'assets/images/lamp.png',
                          name: 'Lamborghini',
                          background: 'assets/images/lamboback.png',
                          car: "Lamborghini",
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Lamborghini Urus') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Lamborghini Urus\n'
                              'available: Yes\n'
                              'price per day: 4000 ₪ perday\n'
                              'colors: Blue, White, Black\n'
                              'fuel capacity: 85L\n'
                              'top speed: 305 km/h',
                          carimage: 'assets/images/urus.png',
                          images: [
                            'assets/images/urusin.png',
                            'assets/images/urusback.png',
                            'assets/images/urusside.png',
                          ],
                          brand: 'assets/images/lamp.png',
                          name: 'Lamborghini',
                          background: 'assets/images/lamboback.png',
                          car: "Lamborghini",
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Lamborghini Gallardo') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Lamborghini Gallardo\n'
                              'available: Yes\n'
                              'price per day: 4200 ₪ perday\n'
                              'colors: Orange, Black, White\n'
                              'fuel capacity: 75L\n'
                              'top speed: 320 km/h',
                          carimage: 'assets/images/gallardo.png',
                          images: [
                            'assets/images/gallardoin.png',
                            'assets/images/gallardoback.png',
                            'assets/images/gallardoside.png',
                          ],
                          brand: 'assets/images/lamp.png',
                          name: 'Lamborghini',
                          background: 'assets/images/lamboback.png',
                          car: "Lamborghini",
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Lamborghini Sián') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Lamborghini Sián\n'
                              'available: Yes\n'
                              'price per day: 7000 ₪ perday\n'
                              'colors: Yellow, Green, Black\n'
                              'fuel capacity: 70L\n'
                              'top speed: 350 km/h',
                          carimage: 'assets/images/sian.png',
                          images: [
                            'assets/images/sianin.png',
                            'assets/images/sianback.png',
                            'assets/images/sianside.png',
                          ],
                          brand: 'assets/images/lamp.png',
                          name: 'Lamborghini',
                          background: 'assets/images/lamboback.png',
                          car: "Lamborghini",
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Lamborghini Murciélago') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Lamborghini Murciélago\n'
                              'available: Yes\n'
                              'price per day: 4800 ₪ perday\n'
                              'colors: Black, White, Grey\n'
                              'fuel capacity: 80L\n'
                              'top speed: 330 km/h',
                          carimage: 'assets/images/murcielago.png',
                          images: [
                            'assets/images/murcielagoin.png',
                            'assets/images/murcielagoback.png',
                            'assets/images/murcielagoside.png',
                          ],
                          brand: 'assets/images/lamp.png',
                          name: 'Lamborghini',
                          background: 'assets/images/lamboback.png',
                          car: "Lamborghini",
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else {
                    if (model == 'Lamborghini Reventón') {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Details(
                            description:
                                'name: Lamborghini Reventón\n'
                                'available: Yes\n'
                                'price per day: 8000 ₪ perday\n'
                                'colors: Grey, Black\n'
                                'fuel capacity: 75L\n'
                                'top speed: 340 km/h',
                            carimage: 'assets/images/reventon.png',
                            images: [
                              'assets/images/reventonin.png',
                              'assets/images/reventonback.png',
                              'assets/images/reventonside.png',
                            ],
                            brand: 'assets/images/lamp.png',
                            name: 'Lamborghini',
                            background: 'assets/images/lamboback.png',
                            car: "Lamborghini",
                            status: status, // pass variable directly
                          ),
                        ),
                      );
                    } else if (model == 'Lamborghini Centenario') {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Details(
                            description:
                                'name: Lamborghini Centenario\n'
                                'available: Yes\n'
                                'price per day: 9000 ₪ perday\n'
                                'colors: Black, White\n'
                                'fuel capacity: 85L\n'
                                'top speed: 350 km/h',
                            carimage: 'assets/images/centenario.png',
                            images: [
                              'assets/images/centenarionin.png',
                              'assets/images/centenarioback.png',
                              'assets/images/centenarioside.png',
                            ],
                            brand: 'assets/images/lamp.png',
                            name: 'Lamborghini',
                            background: 'assets/images/lamboback.png',
                            car: "Lamborghini",
                            status: status, // pass variable directly
                          ),
                        ),
                      );
                    } else if (model == 'Lamborghini Diablo') {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Details(
                            description:
                                'name: Lamborghini Diablo\n'
                                'available: Yes\n'
                                'price per day: 3500 ₪ perday\n'
                                'colors: Red, Black, Yellow\n'
                                'fuel capacity: 80L\n'
                                'top speed: 325 km/h',
                            carimage: 'assets/images/diablo.png',
                            images: [
                              'assets/images/diabloin.png',
                              'assets/images/diabloback.png',
                              'assets/images/diabloside.png',
                            ],
                            brand: 'assets/images/lamp.png',
                            name: 'Lamborghini',
                            background: 'assets/images/lamboback.png',
                            car: "Lamborghini",
                            status: status, // pass variable directly
                          ),
                        ),
                      );
                    }
                  }
                },
                child: Container(
                  height: 220,
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.asset(car['image']!, fit: BoxFit.cover),
                        ),
                      ),
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.5),
                              ],
                            ),
                          ),
                        ),
                      ),
                      // Text info
                      Positioned(
                        bottom: 12,
                        left: 12,
                        right: 12,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              car['name']!,
                              style: const TextStyle(
                                fontSize: 22,
                                fontFamily: 'Times New Roman',
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                shadows: [
                                  Shadow(
                                    color: Colors.black87,
                                    offset: Offset(1, 1),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              car['description']!,
                              style: const TextStyle(
                                fontSize: 16,
                                fontFamily: 'Times New Roman',
                                fontStyle: FontStyle.italic,
                                color: Colors.white70,
                                shadows: [
                                  Shadow(
                                    color: Colors.black54,
                                    offset: Offset(1, 1),
                                    blurRadius: 3,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 2),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class Ferrari extends StatelessWidget {
  final String status;
  const Ferrari({super.key, required this.status});
  final List<Map<String, String>> cars = const [
    {
      'image': 'assets/images/488GTB.png',
      'name': 'Ferrari 488 GTB',
      'description': 'V8 mid-engine supercar',
    },
    {
      'image': 'assets/images/F90Stradale.png',
      'name': 'Ferrari F8 Tributo',
      'description': 'High-performance V8 coupe',
    },
    {
      'image': 'assets/images/LaFerrari.png',
      'name': 'LaFerrari',
      'description': 'Hybrid V12 hypercar',
    },
    {
      'image': 'assets/images/488pista.png',
      'name': 'Ferrari 488 Pista',
      'description': 'Track-focused V8 supercar',
    },
    {
      'image': 'assets/images/Portofino.png',
      'name': 'Ferrari Portofino',
      'description': 'Convertible grand tourer',
    },
    {
      'image': 'assets/images/Roma.png',
      'name': 'Ferrari Roma',
      'description': 'Elegant V8 coupe for comfort and speed',
    },
    {
      'image': 'assets/images/812Superfast.png',
      'name': 'Ferrari 812 Superfast',
      'description': 'V12 front-engine coupe with top speed',
   },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () {
            if (status == 'Register') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Register()),
              );
              return;
            } else if (status == 'Customer') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const CustomerSign()),
              );
            } else if (status == 'Employee') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Employeesignin()),
              );
            } else {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const ManagerSign()),
              );
            }
          },
        ),

        backgroundColor: Colors.black,
        title: Row(
          children: [
            Image.asset('assets/images/ferrari.png', height: 60, width: 60),
            const SizedBox(width: 10),
            const Text(
              'Ferrari',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/ferrariback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: cars.length,
            itemBuilder: (context, index) {
              final car = cars[index];
              return InkWell(
                onTap: () {
                  String model = car['name']!;
                  if (model == 'Ferrari 488 GTB') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Ferrari 488 GTB\n'
                              'available: Yes\n'
                              'price per day: 5000 ₪ perday\n'
                              'colors: Red, Yellow, Black\n'
                              'fuel capacity: 78L\n'
                              'top speed: 330 km/h',
                          carimage: 'assets/images/488GTB.png',
                          images: [
                            'assets/images/488GTBin.png',
                            'assets/images/488GTBback.png',
                            'assets/images/488GTBside.png',
                          ],
                          brand: 'assets/images/ferrari.png',
                          name: 'Ferrari',
                          background: 'assets/images/ferrariback.png',
                          car: 'Ferrari',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Ferrari F8 Tributo') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Ferrari F8 Tributo\n'
                              'available: Yes\n'
                              'price per day: 5500 ₪ perday\n'
                              'colors: Blue, Black, White\n'
                              'fuel capacity: 70L\n'
                              'top speed: 340 km/h',
                          carimage: 'assets/images/F8Tributo.png',
                          images: [
                            'assets/images/F8Tributoin.png',
                            'assets/images/F8Tributoback.png',
                            'assets/images/F8Tributoside.png',
                          ],
                          brand: 'assets/images/ferrari.png',
                          name: 'Ferrari',
                          background: 'assets/images/ferrariback.png',
                          car: 'Ferrari',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'LaFerrari') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: LaFerrari\n'
                              'available: Yes\n'
                              'price per day: 12000 ₪ perday\n'
                              'colors: Red, Yellow, Black\n'
                              'fuel capacity: 85L\n'
                              'top speed: 350 km/h',
                          carimage: 'assets/images/LaFerrari.png',
                          images: [
                            'assets/images/LaFerrarinin.png',
                            'assets/images/LaFerrariback.png',
                            'assets/images/LaFerraraside.png',
                          ],
                          brand: 'assets/images/ferrari.png',
                          name: 'Ferrari',
                          background: 'assets/images/ferrariback.png',
                          car: 'Ferrari',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Ferrari 488 Pista') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Ferrari 488 Pista\n'
                              'available: Yes\n'
                              'price per day: 6500 ₪ perday\n'
                              'colors: Red, White, Black\n'
                              'fuel capacity: 78L\n'
                              'top speed: 340 km/h',
                          carimage: 'assets/images/488pista.png',
                          images: [
                            'assets/images/488Pistain.png',
                            'assets/images/488Pistaback.png',
                            'assets/images/488Pistaside.png',
                          ],
                          brand: 'assets/images/ferrari.png',
                          name: 'Ferrari',
                          background: 'assets/images/ferrariback.png',
                          car: 'Ferrari',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Ferrari Portofino') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Ferrari Portofino\n'
                              'available: Yes\n'
                              'price per day: 4500 ₪ perday\n'
                              'colors: Blue, Black, White\n'
                              'fuel capacity: 70L\n'
                              'top speed: 320 km/h',
                          carimage: 'assets/images/Portofino.png',
                          images: [
                            'assets/images/Portofinoin.png',
                            'assets/images/Portofinoback.png',
                            'assets/images/Portofinoside.png',
                          ],
                          brand: 'assets/images/ferrari.png',
                          name: 'Ferrari',
                          background: 'assets/images/ferrariback.png',
                          car: "Ferrari",
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else {
                    if (model == 'Ferrari Roma') {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Details(
                            description:
                                'name: Ferrari Roma\n'
                                'available: Yes\n'
                                'price per day: 4800 ₪ perday\n'
                                'colors: Silver, Black, White\n'
                                'fuel capacity: 75L\n'
                                'top speed: 320 km/h',
                            carimage: 'assets/images/Roma.png',
                            images: [
                              'assets/images/Romain.png',
                              'assets/images/Romaback.png',
                              'assets/images/Romaside.png',
                            ],
                            brand: 'assets/images/ferrari.png',
                            name: 'Ferrari',
                            background: 'assets/images/ferrariback.png',
                            car: "Ferrari",
                            status: status, // pass variable directly
                          ),
                        ),
                      );
                    } else if (model == 'Ferrari 812 Superfast') {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Details(
                            description:
                                'name: Ferrari 812 Superfast\n'
                                'available: Yes\n'
                                'price per day: 7000 ₪ perday\n'
                                'colors: Red, Yellow, Black\n'
                                'fuel capacity: 90L\n'
                                'top speed: 340 km/h',
                            carimage: 'assets/images/812Superfast.png',
                            images: [
                              'assets/images/812Superfastin.png',
                              'assets/images/812Superfastback.png',
                              'assets/images/812Superfastside.png',
                            ],
                            brand: 'assets/images/ferrari.png',
                            name: 'Ferrari',
                            background: 'assets/images/ferrariback.png',
                            car: 'Ferrari',
                            status: status, // pass variable directly
                          ),
                        ),
                      );
                    }
                  }
                },

                child: Container(
                  height: 220,
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.asset(car['image']!, fit: BoxFit.cover),
                        ),
                      ),
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.5),
                              ],
                            ),
                          ),
                        ),
                      ),
                      // Text info
                      Positioned(
                        bottom: 12,
                        left: 12,
                        right: 12,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              car['name']!,
                              style: const TextStyle(
                                fontSize: 22,
                                fontFamily: 'Times New Roman',
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                shadows: [
                                  Shadow(
                                    color: Colors.black87,
                                    offset: Offset(1, 1),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              car['description']!,
                              style: const TextStyle(
                                fontSize: 16,
                                fontFamily: 'Times New Roman',
                                fontStyle: FontStyle.italic,
                                color: Colors.white70,
                                shadows: [
                                  Shadow(
                                    color: Colors.black54,
                                    offset: Offset(1, 1),
                                    blurRadius: 3,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 2),
                           
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class Bentley extends StatelessWidget {
  final String status;
  const Bentley({super.key, required this.status});
  final List<Map<String, String>> cars = const [
    {
      'image': 'assets/images/ContinentalGT.png',
      'name': 'Bentley Continental GT',
      'description': 'Luxury coupe with strong performance',
    },
    {
      'image': 'assets/images/FlyingSpur.png',
      'name': 'Bentley Flying Spur',
      'description': 'Luxury sedan focused on comfort',
    },
    {
      'image': 'assets/images/Mulsanne.png',
      'name': 'Bentley Mulsanne',
      'description': 'Flagship luxury sedan with rear comfort',
    },
    {
      'image': 'assets/images/Bentayga.png',
      'name': 'Bentley Bentayga',
      'description': 'Luxury SUV with power and space',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
           onPressed: () {
            if (status == 'Register') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Register()),
              );
              return;
            } else if (status == 'Customer') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const CustomerSign()),
              );
            } else if (status == 'Employee') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Employeesignin()),
              );
            } else {
                Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const ManagerSign()),
              );
            }
          },
        ),

        backgroundColor: Colors.black,
        title: Row(
          children: [
            Image.asset('assets/images/bentley.png', height: 60, width: 60),
            const SizedBox(width: 10),
            const Text(
              'Bentley',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/bentleyback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: cars.length,
            itemBuilder: (context, index) {
              final car = cars[index];
              return InkWell(
                onTap: () {
                  String model = car['name']!;
                  if (model == 'Bentley Continental GT') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Bentley Continental GT\n'
                              'available: Yes\n'
                              'price per day: 3500 ₪ perday\n'
                              'colors: Blue, Black, White\n'
                              'fuel capacity: 80L\n'
                              'top speed: 318 km/h',
                          carimage: 'assets/images/ContinentalGT.png',
                          images: [
                            'assets/images/ContinentalGTin.png',
                            'assets/images/ContinentalGTback.png',
                            'assets/images/ContinentalGTside.png',
                          ],
                          brand: 'assets/images/bentley.png',
                          name: 'Bentley',
                          background: 'assets/images/bentleyback.png',
                          car: 'Bentley',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Bentley Flying Spur') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Bentley Flying Spur\n'
                              'available: Yes\n'
                              'price per day: 5000 ₪ perday\n'
                              'colors: Silver, Black, White\n'
                              'fuel capacity: 90L\n'
                              'top speed: 322 km/h',
                          carimage: 'assets/images/FlyingSpur.png',
                          images: [
                            'assets/images/FlyingSpurin.png',
                            'assets/images/FlyingSpurback.png',
                            'assets/images/FlyingSpurside.png',
                          ],
                          brand: 'assets/images/bentley.png',
                          name: 'Bentley',
                          background: 'assets/images/bentleyback.png',
                          car: 'Bentley',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Bentley Mulsanne') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Bentley Mulsanne\n'
                              'available: Yes\n'
                              'price per day: 6500 ₪ perday\n'
                              'colors: Black, White, Grey\n'
                              'fuel capacity: 95L\n'
                              'top speed: 296 km/h',
                          carimage: 'assets/images/Mulsanne.png',
                          images: [
                            'assets/images/Mulsannein.png',
                            'assets/images/Mulsanneback.png',
                            'assets/images/Mulsanneside.png',
                          ],
                          brand: 'assets/images/bentley.png',
                          name: 'Bentley',
                          background: 'assets/images/bentleyback.png',
                          car: 'Bentley',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Bentley Bentayga') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Bentley Bentayga\n'
                              'available: Yes\n'
                              'price per day: 4000 ₪ perday\n'
                              'colors: Brown, Black, White\n'
                              'fuel capacity: 85L\n'
                              'top speed: 301 km/h',
                          carimage: 'assets/images/Bentayga.png',
                          images: [
                            'assets/images/Bentaygain.png',
                            'assets/images/Bentaygaback.png',
                            'assets/images/Bentaygaside.png',
                          ],
                          brand: 'assets/images/bentley.png',
                          name: 'Bentley',
                          background: 'assets/images/bentleyback.png',
                          car: "Bentley",
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  }
                },

                child: Container(
                  height: 220,
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.asset(car['image']!, fit: BoxFit.cover),
                        ),
                      ),
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.5),
                              ],
                            ),
                          ),
                        ),
                      ),
                      // Text info
                      Positioned(
                        bottom: 12,
                        left: 12,
                        right: 12,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              car['name']!,
                              style: const TextStyle(
                                fontSize: 22,
                                fontFamily: 'Times New Roman',
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                shadows: [
                                  Shadow(
                                    color: Colors.black87,
                                    offset: Offset(1, 1),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              car['description']!,
                              style: const TextStyle(
                                fontSize: 16,
                                fontFamily: 'Times New Roman',
                                fontStyle: FontStyle.italic,
                                color: Colors.white70,
                                shadows: [
                                  Shadow(
                                    color: Colors.black54,
                                    offset: Offset(1, 1),
                                    blurRadius: 3,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 2),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class Porsche extends StatelessWidget {
  final String status;
  const Porsche({super.key, required this.status});
  final List<Map<String, String>> cars = const [
    {
      'image': 'assets/images/911.png',
      'name': 'Porsche 911',
      'description': 'High performance sports car',
    },
    {
      'image': 'assets/images/Cayenne.png',
      'name': 'Porsche Cayenne',
      'description': 'Luxury SUV with strong engine',
    },
    {
      'image': 'assets/images/Macan.png',
      'name': 'Porsche Macan',
      'description': 'Compact luxury SUV',
    },
    {
      'image': 'assets/images/Panamera.png',
      'name': 'Porsche Panamera',
      'description': 'Luxury sedan with sport feel',
    },
    {
      'image': 'assets/images/718 Boxster.png',
      'name': 'Porsche 718 Boxster',
      'description': 'Convertible sports car',
    },
    {
      'image': 'assets/images/718 Cayman.png',
      'name': 'Porsche 718 Cayman',
      'description': 'Sport coupe with sharp handling',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () {
            if (status == 'Register') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Register()),
              );
              return;
            } else if (status == 'Customer') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const CustomerSign()),
              );
            } else if (status == 'Employee') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Employeesignin()),
              );
            } else {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const ManagerSign()),
              );
            }
          },
        ),

        backgroundColor: Colors.black,
        title: Row(
          children: [
            Image.asset('assets/images/porsche.png', height: 60, width: 60),
            const SizedBox(width: 10),
            const Text(
              'Porsche',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/porscheback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: cars.length,
            itemBuilder: (context, index) {
              final car = cars[index];
              return InkWell(
                onTap: () {
                  String model = car['name']!;
                  if (model == 'Porsche 911') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Porsche 911\n'
                              'available: Yes\n'
                              'price per day: 5500 ₪ perday\n'
                              'colors: Red, Black, White\n'
                              'fuel capacity: 64L\n'
                              'top speed: 320 km/h',
                          carimage: 'assets/images/911.png',
                          images: [
                            'assets/images/911in.png',
                            'assets/images/911back.png',
                            'assets/images/911side.png',
                          ],
                          brand: 'assets/images/porsche.png',
                          name: 'Porsche',
                          background: 'assets/images/porscheback.png',
                          car: 'Porsche',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Porsche Cayenne') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Porsche Cayenne\n'
                              'available: Yes\n'
                              'price per day: 4200 ₪ perday\n'
                              'colors: Silver, Black, White\n'
                              'fuel capacity: 75L\n'
                              'top speed: 283 km/h',
                          carimage: 'assets/images/Cayenne.png',
                          images: [
                            'assets/images/Cayennein.png',
                            'assets/images/Cayenneback.png',
                            'assets/images/Cayenneside.png',
                          ],
                          brand: 'assets/images/porsche.png',
                          name: 'Porsche',
                          background: 'assets/images/porscheback.png',
                          car: 'Porsche',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Porsche Macan') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Porsche Macan\n'
                              'available: Yes\n'
                              'price per day: 3800 ₪ perday\n'
                              'colors: Blue, Black, White\n'
                              'fuel capacity: 65L\n'
                              'top speed: 259 km/h',
                          carimage: 'assets/images/Macan.png',
                          images: [
                            'assets/images/Macanin.png',
                            'assets/images/Macanback.png',
                            'assets/images/Macanside.png',
                          ],
                          brand: 'assets/images/porsche.png',
                          name: 'Porsche',
                          background: 'assets/images/porscheback.png',
                          car: 'Porsche',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Porsche Panamera') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Porsche Panamera\n'
                              'available: Yes\n'
                              'price per day: 5000 ₪ perday\n'
                              'colors: Black, White, Grey\n'
                              'fuel capacity: 75L\n'
                              'top speed: 310 km/h',
                          carimage: 'assets/images/Panamera.png',
                          images: [
                            'assets/images/Panamerain.png',
                            'assets/images/Panameraback.png',
                            'assets/images/Panameraside.png',
                          ],
                          brand: 'assets/images/porsche.png',
                          name: 'Porsche',
                          background: 'assets/images/porscheback.png',
                          car: "Porsche",
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Porsche 718 Boxster') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Porsche 718 Boxster\n'
                              'available: Yes\n'
                              'price per day: 4800 ₪ perday\n'
                              'colors: Red, Black, White\n'
                              'fuel capacity: 64L\n'
                              'top speed: 285 km/h',
                          carimage: 'assets/images/718 Boxster.png',
                          images: [
                            'assets/images/718Boxsterin.png',
                            'assets/images/718Boxsterback.png',
                            'assets/images/718Boxsterside.png',
                          ],
                          brand: 'assets/images/porsche.png',
                          name: 'Porsche',
                          background: 'assets/images/porscheback.png',
                          car: "Porsche",
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Porsche 718 Cayman') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Porsche 718 Cayman\n'
                              'available: Yes\n'
                              'price per day: 4700 ₪ perday\n'
                              'colors: Blue, Black, White\n'
                              'fuel capacity: 64L\n'
                              'top speed: 275 km/h',
                          carimage: 'assets/images/718 Cayman.png',
                          images: [
                            'assets/images/718Caymanin.png',
                            'assets/images/718Caymanback.png',
                            'assets/images/718Caymanside.png',
                          ],
                          brand: 'assets/images/porsche.png',
                          name: 'Porsche',
                          background: 'assets/images/porscheback.png',
                          car: "Porsche",
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  }
                },
                child: Container(
                  height: 220,
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.asset(car['image']!, fit: BoxFit.cover),
                        ),
                      ),
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.5),
                              ],
                            ),
                          ),
                        ),
                      ),
                      // Text info
                      Positioned(
                        bottom: 12,
                        left: 12,
                        right: 12,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              car['name']!,
                              style: const TextStyle(
                                fontSize: 22,
                                fontFamily: 'Times New Roman',
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                shadows: [
                                  Shadow(
                                    color: Colors.black87,
                                    offset: Offset(1, 1),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              car['description']!,
                              style: const TextStyle(
                                fontSize: 16,
                                fontFamily: 'Times New Roman',
                                fontStyle: FontStyle.italic,
                                color: Colors.white70,
                                shadows: [
                                  Shadow(
                                    color: Colors.black54,
                                    offset: Offset(1, 1),
                                    blurRadius: 3,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 2),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class Mercedes extends StatelessWidget {
  final String status;
  const Mercedes({super.key, required this.status});
  final List<Map<String, String>> cars = const [
    {
      'image': 'assets/images/AMGGT.png',
      'name': 'Mercedes-AMG GT',
      'description': 'High-performance sports car',
    },
    {
      'image': 'assets/images/sclass.png',
      'name': 'Mercedes-Benz S-Class',
      'description': 'Luxury sedan with advanced features',
    },
    {
      'image': 'assets/images/gclass.png',
      'name': 'Mercedes-Benz G-Class',
      'description': 'Iconic luxury SUV with off-road capability',
    },
    {
      'image': 'assets/images/aclass.png',
      'name': 'Mercedes-Benz A-Class',
      'description': 'Compact luxury hatchback',
    },
    {
      'image': 'assets/images/eclass.png',
      'name': 'Mercedes-Benz E-Class',
      'description': 'Executive sedan with comfort and style',
    },
    {
      'image': 'assets/images/CClass.png',
      'name': 'Mercedes-Benz C-Class',
      'description': 'Executive sedan with comfort and style',
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () {
            if (status == 'Register') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Register()),
              );
              return;
            } else if (status == 'Customer') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const CustomerSign()),
              );
            } else if (status == 'Employee') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Employeesignin()),
              );
            } else {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const ManagerSign()),
              );
            }
          },
        ),

        backgroundColor: Colors.black,
        title: Row(
          children: [
            Image.asset('assets/images/mercedes.png', height: 60, width: 60),
            const SizedBox(width: 10),
            const Text(
              'Mercedes',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/mercedesback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: cars.length,
            itemBuilder: (context, index) {
              final car = cars[index];
              return InkWell(
                onTap: () {
                  String model = car['name']!;
                  if (model == 'Mercedes-AMG GT') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Mercedes-AMG GT\n'
                              'available: Yes\n'
                              'price per day: 6000 ₪ perday\n'
                              'colors: Yellow, Black, White\n'
                              'fuel capacity: 78L\n'
                              'top speed: 318 km/h',
                          carimage: 'assets/images/AMGGT.png',
                          images: [
                            'assets/images/AMGGTin.png',
                            'assets/images/AMGGTback.png',
                            'assets/images/AMGGTside.png',
                          ],
                          brand: 'assets/images/mercedes.png',
                          name: 'Mercedes',
                          background: 'assets/images/mercedesback.png',
                          car: 'Mercedes',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Mercedes-Benz S-Class') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Mercedes-Benz S-Class\n'
                              'available: Yes\n'
                              'price per day: 5500 ₪ perday\n'
                              'colors: Silver, Black, White\n'
                              'fuel capacity: 82L\n'
                              'top speed: 250 km/h',
                          carimage: 'assets/images/sclass.png',
                          images: [
                            'assets/images/sclassin.png',
                            'assets/images/sclassback.png',
                            'assets/images/sclassside.png',
                          ],
                          brand: 'assets/images/mercedes.png',
                          name: 'Mercedes',
                          background: 'assets/images/mercedesback.png',
                          car: 'Mercedes',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Mercedes-Benz G-Class') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Mercedes-Benz G-Class\n'
                              'available: Yes\n'
                              'price per day: 7000 ₪ perday\n'
                              'colors: Green, Black, White\n'
                              'fuel capacity: 96L\n'
                              'top speed: 240 km/h',
                          carimage: 'assets/images/gclass.png',
                          images: [
                            'assets/images/gclassin.png',
                            'assets/images/gclassback.png',
                            'assets/images/gclassside.png',
                          ],
                          brand: 'assets/images/mercedes.png',
                          name: 'Mercedes',
                          background: 'assets/images/mercedesback.png',
                          car: 'Mercedes',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Mercedes-Benz A-Class') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Mercedes-Benz A-Class\n'
                              'available: Yes\n'
                              'price per day: 3000 ₪ perday\n'
                              'colors: Blue, Black, White\n'
                              'fuel capacity: 50L\n'
                              'top speed: 240 km/h',
                          carimage: 'assets/images/aclass.png',
                          images: [
                            'assets/images/aclassin.png',
                            'assets/images/aclassback.png',
                            'assets/images/aclassside.png',
                          ],
                          brand: 'assets/images/mercedes.png',
                          name: 'Mercedes',
                          background: 'assets/images/mercedesback.png',
                          car: "Mercedes",
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Mercedes-Benz E-Class') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Mercedes-Benz E-Class\n'
                              'available: Yes\n'
                              'price per day: 4500 ₪ perday\n'
                              'colors: Black, White, Grey\n'
                              'fuel capacity: 66L\n'
                              'top speed: 250 km/h',
                          carimage: 'assets/images/eclass.png',
                          images: [
                            'assets/images/eclassin.png',
                            'assets/images/eclassback.png',
                            'assets/images/eclassside.png',
                          ],
                          brand: 'assets/images/mercedes.png',
                          name: 'Mercedes',
                          background: 'assets/images/mercedesback.png',
                          car: 'Mercedes',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Mercedes-Benz C-Class') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Mercedes-Benz C-Class\n'
                              'available: Yes\n'
                              'price per day: 4500 ₪ perday\n'
                              'colors: Silver, Black, White\n'
                              'fuel capacity: 66L\n'
                              'top speed: 240 km/h',
                          carimage: 'assets/images/CClass.png',
                          images: [
                            'assets/images/CClassin.png',
                            'assets/images/CClassback.png',
                            'assets/images/CClassside.png',
                          ],
                          brand: 'assets/images/mercedes.png',
                          name: 'Mercedes',
                          background: 'assets/images/mercedesback.png',
                          car: "Mercedes",
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  }
                },
                child: Container(
                  height: 220,
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.asset(car['image']!, fit: BoxFit.cover),
                        ),
                      ),
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.5),
                              ],
                            ),
                          ),
                        ),
                      ),
                      // Text info
                      Positioned(
                        bottom: 12,
                        left: 12,
                        right: 12,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              car['name']!,
                              style: const TextStyle(
                                fontSize: 22,
                                fontFamily: 'Times New Roman',
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                shadows: [
                                  Shadow(
                                    color: Colors.black87,
                                    offset: Offset(1, 1),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              car['description']!,
                              style: const TextStyle(
                                fontSize: 16,
                                fontFamily: 'Times New Roman',
                                fontStyle: FontStyle.italic,
                                color: Colors.white70,
                                shadows: [
                                  Shadow(
                                    color: Colors.black54,
                                    offset: Offset(1, 1),
                                    blurRadius: 3,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 2),
                         
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class McLaren extends StatelessWidget {
  final String status;
  const McLaren({super.key, required this.status});

  final List<Map<String, String>> cars = const [
    {
      'image': 'assets/images/f1.png',
      'name': 'McLaren F1',
      'description': 'Legendary supercar with record speed',
    },
    {
      'image': 'assets/images/720S.png',
      'name': 'McLaren 720S',
      'description': 'Modern supercar with extreme performance',
    },
    {
      'image': 'assets/images/650S.png',
      'name': 'McLaren 650S',
      'description': 'Powerful coupe built for daily driving',
    },
    {
      'image': 'assets/images/Senna.png',
      'name': 'McLaren Senna',
      'description': 'Track focused car with maximum downforce',
    },
    {
      'image': 'assets/images/artura.png',
      'name': 'McLaren Artura',
      'description': 'Hybrid supercar with sharp handling',
    },
    {
      'image': 'assets/images/Elva.png',
      'name': 'McLaren Elva',
      'description': 'Open top speedster with no windshield',
    },
    {
      'image': 'assets/images/765LT.png',
      'name': 'McLaren 765LT',
      'description': 'Lightweight longtail built for the track',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
           onPressed: () {
            if (status == 'Register') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Register()),
              );
              return;
            } else if (status == 'Customer') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const CustomerSign()),
              );
            } else if (status == 'Employee') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Employeesignin()),
              );
            } else {
                Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const ManagerSign()),
              );
            }
          },
        ),

        backgroundColor: Colors.black,
        title: Row(
          children: [
            Image.asset('assets/images/mclaren.png', height: 60, width: 60),
            const SizedBox(width: 10),
            const Text(
              'McLaren',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/mcLarenback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: cars.length,
            itemBuilder: (context, index) {
              final car = cars[index];
              return InkWell(
                onTap: () {
                  String model = car['name']!;
                  if (model == 'McLaren F1') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: McLaren F1\n'
                              'available: Yes\n'
                              'price per day: 8000 ₪ perday\n'
                              'colors: Yellow, Black, White\n'
                              'fuel capacity: 90L\n'
                              'top speed: 386 km/h',
                          carimage: 'assets/images/f1.png',
                          images: [
                            'assets/images/f1in.png',
                            'assets/images/f1back.png',
                            'assets/images/f1side.png',
                          ],
                          brand: 'assets/images/mclaren.png',
                          name: 'McLaren',
                          background: 'assets/images/mcLarenback.png',
                          car: 'McLaren',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'McLaren 720S') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: McLaren 720S\n'
                              'available: Yes\n'
                              'price per day: 7500 ₪ perday\n'
                              'colors: Silver, Black, White\n'
                              'fuel capacity: 72L\n'
                              'top speed: 341 km/h',
                          carimage: 'assets/images/720S.png',
                          images: [
                            'assets/images/720Sin.png',
                            'assets/images/720Sback.png',
                            'assets/images/720Sside.png',
                          ],
                          brand: 'assets/images/mclaren.png',
                          name: 'McLaren',
                          background: 'assets/images/mcLarenback.png',
                          car: 'McLaren',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'McLaren 650S') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: McLaren 650S\n'
                              'available: Yes\n'
                              'price per day: 7000 ₪ perday\n'
                              'colors: Orange, Black, White\n'
                              'fuel capacity: 68L\n'
                              'top speed: 333 km/h',
                          carimage: 'assets/images/650S.png',
                          images: [
                            'assets/images/650Sin.png',
                            'assets/images/650Sback.png',
                            'assets/images/650Sside.png',
                          ],
                          brand: 'assets/images/mclaren.png',
                          name: 'McLaren',
                          background: 'assets/images/mcLarenback.png',
                          car: 'McLaren',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'McLaren Senna') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: McLaren Senna\n'
                              'available: Yes\n'
                              'price per day: 9000 ₪ perday\n'
                              'colors: Green, Black, White\n'
                              'fuel capacity: 72L\n'
                              'top speed: 340 km/h',
                          carimage: 'assets/images/Senna.png',
                          images: [
                            'assets/images/Sennain.png',
                            'assets/images/Sennaback.png',
                            'assets/images/Sennaside.png',
                          ],
                          brand: 'assets/images/mclaren.png',
                          name: 'McLaren',
                          background: 'assets/images/mcLarenback.png',
                          car: 'McLaren',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'McLaren Artura') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: McLaren Artura\n'
                              'available: Yes\n'
                              'price per day: 7200 ₪ perday\n'
                              'colors: Blue, Black, White\n'
                              'fuel capacity: 72L\n'
                              'top speed: 330 km/h',
                          carimage: 'assets/images/artura.png',
                          images: [
                            'assets/images/arturain.png',
                            'assets/images/arturaback.png',
                            'assets/images/arturaside.png',
                          ],
                          brand: 'assets/images/mclaren.png',
                          name: 'McLaren',
                          background: 'assets/images/mcLarenback.png',
                          car: 'McLaren',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'McLaren Elva') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: McLaren Elva\n'
                              'available: Yes\n'
                              'price per day: 8500 ₪ perday\n'
                              'colors: White, Black, Orange\n'
                              'fuel capacity: 68L\n'
                              'top speed: 330 km/h',
                          carimage: 'assets/images/Elva.png',
                          images: [
                            'assets/images/Elvain.png',
                            'assets/images/Elvaback.png',
                            'assets/images/Elvaside.png',
                          ],
                          brand: 'assets/images/mclaren.png',
                          name: 'McLaren',
                          background: 'assets/images/mcLarenback.png',
                          car: "McLaren",
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'McLaren 765LT') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: McLaren 765LT\n'
                              'available: Yes\n'
                              'price per day: 7800 ₪ perday\n'
                              'colors: Red, Black, White\n'
                              'fuel capacity: 72L\n'
                              'top speed: 330 km/h',
                          carimage: 'assets/images/765LT.png',
                          images: [
                            'assets/images/765LTin.png',
                            'assets/images/765LTback.png',
                            'assets/images/765LTside.png',
                          ],
                          brand: 'assets/images/mclaren.png',
                          name: 'McLaren',
                          background: 'assets/images/mcLarenback.png',
                          car: "McLaren",
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  }
                },
                child: Container(
                  height: 220,
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.asset(car['image']!, fit: BoxFit.cover),
                        ),
                      ),
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.5),
                              ],
                            ),
                          ),
                        ),
                      ),
                      // Text info
                      Positioned(
                        bottom: 12,
                        left: 12,
                        right: 12,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              car['name']!,
                              style: const TextStyle(
                                fontSize: 22,
                                fontFamily: 'Times New Roman',
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                shadows: [
                                  Shadow(
                                    color: Colors.black87,
                                    offset: Offset(1, 1),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              car['description']!,
                              style: const TextStyle(
                                fontSize: 16,
                                fontFamily: 'Times New Roman',
                                fontStyle: FontStyle.italic,
                                color: Colors.white70,
                                shadows: [
                                  Shadow(
                                    color: Colors.black54,
                                    offset: Offset(1, 1),
                                    blurRadius: 3,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 2),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class Bugatti extends StatelessWidget {
  final String status;
  const Bugatti({super.key, required this.status});

  final List<Map<String, String>> cars = const [
    {
      'image': 'assets/images/veyron.png',
      'name': 'Bugatti Veyron',
      'description': 'Iconic hypercar with extreme top speed',
    },
    {
      'image': 'assets/images/chiron.png',
      'name': 'Bugatti Chiron',
      'description': 'Luxury hypercar with massive power',
    },
    {
      'image': 'assets/images/divo.png',
      'name': 'Bugatti Divo',
      'description': 'Track focused version of Chiron',
    },
    {
      'image': 'assets/images/EB110.png',
      'name': 'Bugatti EB110',
      'description': 'Classic supercar from the 1990s',
    },
    {
      'image': 'assets/images/LaVoitureNoire.png',
      'name': 'Bugatti La Voiture Noire',
      'description': 'Ultra rare luxury hypercar',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () {
            if (status == 'Register') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Register()),
              );
              return;
            } else if (status == 'Customer') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const CustomerSign()),
              );
            } else if (status == 'Employee') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Employeesignin()),
              );
            } else {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const ManagerSign()),
              );
            }
          },
        ),

        backgroundColor: Colors.black,
        title: Row(
          children: [
            Image.asset('assets/images/buggati.png', height: 60, width: 60),
            const SizedBox(width: 10),
            const Text(
              'Bugatti',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/bugattiback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: cars.length,
            itemBuilder: (context, index) {
              final car = cars[index];
              return InkWell(
                onTap: () {
                  String model = car['name']!;
                  if (model == 'Bugatti Veyron') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Bugatti Veyron\n'
                              'available: Yes\n'
                              'price per day: 10000 ₪ perday\n'
                              'colors: Blue, Black, White\n'
                              'fuel capacity: 100L\n'
                              'top speed: 407 km/h',
                          carimage: 'assets/images/veyron.png',
                          images: [
                            'assets/images/veyronin.png',
                            'assets/images/veyronback.png',
                            'assets/images/veyronside.png',
                          ],
                          brand: 'assets/images/buggati.png',
                          name: 'Bugatti',
                          background: 'assets/images/bugattiback.png',
                          car: 'Bugatti',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Bugatti Chiron') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Bugatti Chiron\n'
                              'available: Yes\n'
                              'price per day: 12000 ₪ perday\n'
                              'colors: Silver, Black, White\n'
                              'fuel capacity: 100L\n'
                              'top speed: 420 km/h',
                          carimage: 'assets/images/chiron.png',
                          images: [
                            'assets/images/chironin.png',
                            'assets/images/chironback.png',
                            'assets/images/chironside.png',
                          ],
                          brand: 'assets/images/buggati.png',
                          name: 'Bugatti',
                          background: 'assets/images/bugattiback.png',
                          car: 'Bugatti',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Bugatti Divo') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Bugatti Divo\n'
                              'available: Yes\n'
                              'price per day: 13000 ₪ perday\n'
                              'colors: Red, Black, White\n'
                              'fuel capacity: 100L\n'
                              'top speed: 380 km/h',
                          carimage: 'assets/images/divo.png',
                          images: [
                            'assets/images/divoin.png',
                            'assets/images/divoback.png',
                            'assets/images/divoside.png',
                          ],
                          brand: 'assets/images/buggati.png',
                          name: 'Bugatti',
                          background: 'assets/images/bugattiback.png',
                          car: 'Bugatti',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Bugatti EB110') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Bugatti EB110\n'
                              'available: Yes\n'
                              'price per day: 9000 ₪ perday\n'
                              'colors: Yellow, Black, White\n'
                              'fuel capacity: 90L\n'
                              'top speed: 343 km/h',
                          carimage: 'assets/images/EB110.png',
                          images: [
                            'assets/images/EB110in.png',
                            'assets/images/EB110back.png',
                            'assets/images/EB110side.png',
                          ],
                          brand: 'assets/images/buggati.png',
                          name: 'Bugatti',
                          background: 'assets/images/bugattiback.png',
                          car: 'Bugatti',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Bugatti La Voiture Noire') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Bugatti La Voiture Noire\n'
                              'available: Yes\n'
                              'price per day: 15000 ₪ perday\n'
                              'colors: Black\n'
                              'fuel capacity: 100L\n'
                              'top speed: 420 km/h',
                          carimage: 'assets/images/LaVoitureNoire.png',
                          images: [
                            'assets/images/LaVoitureNoirein.png',
                            'assets/images/LaVoitureNoireback.png',
                            'assets/images/LaVoitureNoireside.png',
                          ],
                          brand: 'assets/images/buggati.png',
                          name: 'Bugatti',
                          background: 'assets/images/bugattiback.png',
                          car: 'Bugatti',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  }
                },
                child: Container(
                  height: 220,
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.asset(car['image']!, fit: BoxFit.cover),
                        ),
                      ),
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.5),
                              ],
                            ),
                          ),
                        ),
                      ),
                      // Text info
                      Positioned(
                        bottom: 12,
                        left: 12,
                        right: 12,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              car['name']!,
                              style: const TextStyle(
                                fontSize: 22,
                                fontFamily: 'Times New Roman',
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                shadows: [
                                  Shadow(
                                    color: Colors.black87,
                                    offset: Offset(1, 1),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              car['description']!,
                              style: const TextStyle(
                                fontSize: 16,
                                fontFamily: 'Times New Roman',
                                fontStyle: FontStyle.italic,
                                color: Colors.white70,
                                shadows: [
                                  Shadow(
                                    color: Colors.black54,
                                    offset: Offset(1, 1),
                                    blurRadius: 3,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 2),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class astonmartin extends StatelessWidget {
  final String status;
  const astonmartin({super.key, required this.status});
  final List<Map<String, String>> cars = const [
    {
      'image': 'assets/images/DB5.png',
      'name': 'Aston Martin DB5',
      'description': 'Classic grand tourer with iconic design',
    },
    {
      'image': 'assets/images/Vanquish.png',
      'name': 'Aston Martin Vanquish',
      'description': 'Flagship coupe with strong performance',
    },
    {
      'image': 'assets/images/Rapide.png',
      'name': 'Aston Martin Rapide',
      'description': 'Four door sports sedan',
    },
    {
      'image': 'assets/images/Valkyrie.png',
      'name': 'Aston Martin Valkyrie',
      'description': 'Extreme hybrid hypercar',
    },
    {
      'image': 'assets/images/DBSSuperleggera.png',
      'name': 'Aston Martin DBS Superleggera',
      'description': 'High power grand tourer',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () {
            if (status == 'Register') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Register()),
              );
              return;
            } else if (status == 'Customer') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const CustomerSign()),
              );
            } else if (status == 'Employee') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Employeesignin()),
              );
            } else {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const ManagerSign()),
              );
            }
          },
        ),

        backgroundColor: Colors.black,
        title: Row(
          children: [
            Image.asset('assets/images/astonmartin.png', height: 60, width: 60),
            const SizedBox(width: 10),
            const Text(
              'Aston Martin',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/astonmartinback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: cars.length,
            itemBuilder: (context, index) {
              final car = cars[index];
              return InkWell(
                onTap: () {
                  String model = car['name']!;
                  if (model == 'Aston Martin DB5') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Aston Martin DB5\n'
                              'available: Yes\n'
                              'price per day: 6000 ₪ perday\n'
                              'colors: Silver, Black, White\n'
                              'fuel capacity: 77L\n'
                              'top speed: 230 km/h',
                          carimage: 'assets/images/DB5.png',
                          images: [
                            'assets/images/DB5in.png',
                            'assets/images/DB5back.png',
                            'assets/images/DB5side.png',
                          ],
                          brand: 'assets/images/astonmartin.png',
                          name: 'Aston Martin',
                          background: 'assets/images/astonmartinback.png',
                          car: 'Aston Martin',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Aston Martin Vanquish') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Aston Martin Vanquish\n'
                              'available: Yes\n'
                              'price per day: 7500 ₪ perday\n'
                              'colors: Green, Black, White\n'
                              'fuel capacity: 78L\n'
                              'top speed: 323 km/h',
                          carimage: 'assets/images/Vanquish.png',
                          images: [
                            'assets/images/Vanquishin.png',
                            'assets/images/Vanquishback.png',
                            'assets/images/Vanquishside.png',
                          ],
                          brand: 'assets/images/astonmartin.png',
                          name: 'Aston Martin',
                          background: 'assets/images/astonmartinback.png',
                          car: 'Aston Martin',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Aston Martin Rapide') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Aston Martin Rapide\n'
                              'available: Yes\n'
                              'price per day: 6800 ₪ perday\n'
                              'colors: Blue, Black, White\n'
                              'fuel capacity: 78L\n'
                              'top speed: 250 km/h',
                          carimage: 'assets/images/Rapide.png',
                          images: [
                            'assets/images/Rapidein.png',
                            'assets/images/Rapideback.png',
                            'assets/images/Rapideside.png',
                          ],
                          brand: 'assets/images/astonmartin.png',
                          name: 'Aston Martin',
                          background: 'assets/images/astonmartinback.png',
                          car: 'Aston Martin',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Aston Martin Valkyrie') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Aston Martin Valkyrie\n'
                              'available: Yes\n'
                              'price per day: 15000 ₪ perday\n'
                              'colors: Red, Black, White\n'
                              'fuel capacity: 78L\n'
                              'top speed: 402 km/h',
                          carimage: 'assets/images/Valkyrie.png',
                          images: [
                            'assets/images/Valkyriein.png',
                            'assets/images/Valkyrieback.png',
                            'assets/images/Valkyrieside.png',
                          ],
                          brand: 'assets/images/astonmartin.png',
                          name: 'Aston Martin',
                          background: 'assets/images/astonmartinback.png',
                          car: 'Aston Martin',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Aston Martin DBS Superleggera') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Aston Martin DBS Superleggera\n'
                              'available: Yes\n'
                              'price per day: 8000 ₪ perday\n'
                              'colors: Grey, Black, White\n'
                              'fuel capacity: 78L\n'
                              'top speed: 340 km/h',
                          carimage: 'assets/images/DBSSuperleggera.png',
                          images: [
                            'assets/images/DBSSuperleggerain.png',
                            'assets/images/DBSSuperleggeraback.png',
                            'assets/images/DBSSuperleggeraside.png',
                          ],
                          brand: 'assets/images/astonmartin.png',
                          name: 'Aston Martin',
                          background: 'assets/images/astonmartinback.png',
                          car: 'Aston Martin',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  }
                },
                child: Container(
                  height: 220,
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.asset(car['image']!, fit: BoxFit.cover),
                        ),
                      ),
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.5),
                              ],
                            ),
                          ),
                        ),
                      ),
                      // Text info
                      Positioned(
                        bottom: 12,
                        left: 12,
                        right: 12,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              car['name']!,
                              style: const TextStyle(
                                fontSize: 22,
                                fontFamily: 'Times New Roman',
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                shadows: [
                                  Shadow(
                                    color: Colors.black87,
                                    offset: Offset(1, 1),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              car['description']!,
                              style: const TextStyle(
                                fontSize: 16,
                                fontFamily: 'Times New Roman',
                                fontStyle: FontStyle.italic,
                                color: Colors.white70,
                                shadows: [
                                  Shadow(
                                    color: Colors.black54,
                                    offset: Offset(1, 1),
                                    blurRadius: 3,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 2),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class Audi extends StatelessWidget {
  final String status;
  const Audi({super.key, required this.status});
  final List<Map<String, String>> cars = const [
    {
      'image': 'assets/images/A4.png',
      'name': 'Audi A4',
      'description': 'Compact luxury sedan for daily use',
    },
    {
      'image': 'assets/images/TT.png',
      'name': 'Audi TT',
      'description': 'Sport coupe with sharp handling',
    },
    {
      'image': 'assets/images/AudiQ7.png',
      'name': 'Audi Q7',
      'description': 'Large SUV with family comfort',
    },
    {
      'image': 'assets/images/AudiR8.png',
      'name': 'Audi R8',
      'description': 'Supercar with V10 performance',
    },
    {
      'image': 'assets/images/e-tronGT.png',
      'name': 'Audi e-tron GT',
      'description': 'Electric performance sedan',
    },
    {
      'image': 'assets/images/AudiRS6.png',
      'name': 'Audi RS6',
      'description': 'High performance sport wagon',
    },
    {
      'image': 'assets/images/AudiQ3.png',
      'name': 'Audi Q3',
      'description': 'Compact SUV for city driving',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () {
            if (status == 'Register') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Register()),
              );
              return;
            } else if (status == 'Customer') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const CustomerSign()),
              );
            } else if (status == 'Employee') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Employeesignin()),
              );
            } else {
                Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const ManagerSign()),
              );
            }
          },
        ),

        backgroundColor: Colors.black,
        title: Row(
          children: [
            Image.asset('assets/images/audi.png', height: 60, width: 60),
            const SizedBox(width: 10),
            const Text(
              'Audi',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/audiback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: cars.length,
            itemBuilder: (context, index) {
              final car = cars[index];
              return InkWell(
                onTap: () {
                  String model = car['name']!;
                  if (model == 'Audi A4') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Audi A4\n'
                              'available: Yes\n'
                              'price per day: 400 ₪ perday\n'
                              'colors: Black, White, Grey\n'
                              'fuel capacity: 54L\n'
                              'top speed: 210 km/h',
                          carimage: 'assets/images/A4.png',
                          images: [
                            'assets/images/A4in.png',
                            'assets/images/A4back.png',
                            'assets/images/A4side.png',
                          ],
                          brand: 'assets/images/audi.png',
                          name: 'Audi',
                          background: 'assets/images/audiback.png',
                          car: 'Audi',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Audi TT') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Audi TT\n'
                              'available: Yes\n'
                              'price per day: 800 ₪ perday\n'
                              'colors: Red, White, Grey\n'
                              'fuel capacity: 50L\n'
                              'top speed: 250 km/h',
                          carimage: 'assets/images/TT.png',
                          images: [
                            'assets/images/TTin.png',
                            'assets/images/TTback.png',
                            'assets/images/TTside.png',
                          ],
                          brand: 'assets/images/audi.png',
                          name: 'Audi',
                          background: 'assets/images/audiback.png',
                          car: 'Audi',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Audi Q7') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Audi Q7\n'
                              'available: Yes\n'
                              'price per day: 900 ₪ perday\n'
                              'colors: Black, White, Grey\n'
                              'fuel capacity: 70L\n'
                              'top speed: 240 km/h',
                          carimage: 'assets/images/AudiQ7.png',
                          images: [
                            'assets/images/Q7in.png',
                            'assets/images/Q7back.png',
                            'assets/images/Q7side.png',
                          ],
                          brand: 'assets/images/audi.png',
                          name: 'Audi',
                          background: 'assets/images/audiback.png',
                          car: 'Audi',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Audi R8') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Audi R8\n'
                              'available: Yes\n'
                              'price per day: 2000 ₪ perday\n'
                              'colors: Yellow, White, Grey\n'
                              'fuel capacity: 83L\n'
                              'top speed: 330 km/h',
                          carimage: 'assets/images/AudiR8.png',
                          images: [
                            'assets/images/AudiR8in.png',
                            'assets/images/AudiR8back.png',
                            'assets/images/AudiR8side.png',
                          ],
                          brand: 'assets/images/audi.png',
                          name: 'Audi',
                          background: 'assets/images/audiback.png',
                          car: 'Audi',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Audi e-tron GT') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Audi e-tron GT\n'
                              'available: Yes\n'
                              'price per day: 1800 ₪ perday\n'
                              'colors: Blue, White, Grey\n'
                              'fuel capacity: Electric\n'
                              'top speed: 245 km/h',
                          carimage: 'assets/images/e-tronGT.png',
                          images: [
                            'assets/images/etronGTin.png',
                            'assets/images/etronGTback.png',
                            'assets/images/etronGTside.png',
                          ],
                          brand: 'assets/images/audi.png',
                          name: 'Audi',
                          background: 'assets/images/audiback.png',
                          car: 'Audi',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Audi RS6') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Audi RS6\n'
                              'available: Yes\n'
                              'price per day: 1600 ₪ perday\n'
                              'colors: Black, White, Grey\n'
                              'fuel capacity: 73L\n'
                              'top speed: 305 km/h',
                          carimage: 'assets/images/AudiRS6.png',
                          images: [
                            'assets/images/AudiRS6in.png',
                            'assets/images/AudiRS6back.png',
                            'assets/images/AudiRS6side.png',
                          ],
                          brand: 'assets/images/audi.png',
                          name: 'Audi',
                          background: 'assets/images/audiback.png',
                          car: 'Audi',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Audi Q3') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Audi Q3\n'
                              'available: Yes\n'
                              'price per day: 700 ₪ perday\n'
                              'colors: Blue, White, Grey\n'
                              'fuel capacity: 60L\n'
                              'top speed: 230 km/h',
                          carimage: 'assets/images/AudiQ3.png',
                          images: [
                            'assets/images/AudiQ3in.png',
                            'assets/images/AudiQ3back.png',
                            'assets/images/AudiQ3side.png',
                          ],
                          brand: 'assets/images/audi.png',
                          name: 'Audi',
                          background: 'assets/images/audiback.png',
                          car: 'Audi',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  }
                },
                child: Container(
                  height: 220,
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.asset(car['image']!, fit: BoxFit.cover),
                        ),
                      ),
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.5),
                              ],
                            ),
                          ),
                        ),
                      ),
                      // Text info
                      Positioned(
                        bottom: 12,
                        left: 12,
                        right: 12,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              car['name']!,
                              style: const TextStyle(
                                fontSize: 22,
                                fontFamily: 'Times New Roman',
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                shadows: [
                                  Shadow(
                                    color: Colors.black87,
                                    offset: Offset(1, 1),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              car['description']!,
                              style: const TextStyle(
                                fontSize: 16,
                                fontFamily: 'Times New Roman',
                                fontStyle: FontStyle.italic,
                                color: Colors.white70,
                                shadows: [
                                  Shadow(
                                    color: Colors.black54,
                                    offset: Offset(1, 1),
                                    blurRadius: 3,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 2),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class Mustang extends StatelessWidget {
  final String status;
  const Mustang({super.key, required this.status});
  final List<Map<String, String>> cars = const [
    {
      'image': 'assets/images/FordMustang.png',
      'name': 'Ford Mustang',
      'description': 'Classic American muscle car',
    },
    {
      'image': 'assets/images/ShelbyGT350.png',
      'name': 'Mustang Shelby GT350',
      'description': 'Track-focused performance coupe',
    },
    {
      'image': 'assets/images/Mach1.png',
      'name': 'Mustang Mach 1',
      'description': 'Balanced performance and heritage',
    },
    {
      'image': 'assets/images/Boss302.png',
      'name': 'Mustang Boss 302',
      'description': 'Classic track-leaning muscle car',
    },
    {
      'image': 'assets/images/EcoBoost.png',
      'name': 'Mustang EcoBoost',
      'description': 'Turbo 4-cylinder for daily driving',
    },
    {
      'image': 'assets/images/MustangGT.png',
      'name': 'Mustang GT',
      'description': 'V8 powered high-performance version',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
           onPressed: () {
            if (status == 'Register') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Register()),
              );
              return;
            } else if (status == 'Customer') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const CustomerSign()),
              );
            } else if (status == 'Employee') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Employeesignin()),
              );
            } else {
                Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const ManagerSign()),
              );
            }
          },
        ),

        backgroundColor: Colors.black,
        title: Row(
          children: [
            Image.asset('assets/images/mustang.png', height: 60, width: 60),
            const SizedBox(width: 10),
            const Text(
              'Mustang',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/Mustangback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: cars.length,
            itemBuilder: (context, index) {
              final car = cars[index];
              return InkWell(
                onTap: () {
                  String model = car['name']!;
                  if (model == 'Ford Mustang') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Ford Mustang\n'
                              'available: Yes\n'
                              'price per day: 500 ₪ perday\n'
                              'colors: Red, Blue, Black\n'
                              'fuel capacity: 61L\n'
                              'top speed: 250 km/h',
                          carimage: 'assets/images/FordMustang.png',
                          images: [
                            'assets/images/FordMustangin.png',
                            'assets/images/FordMustangback.png',
                            'assets/images/FordMustangside.png',
                          ],
                          brand: 'assets/images/mustang.png',
                          name: 'Mustang',
                          background: 'assets/images/Mustangback.png',
                          car: 'Mustang',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Mustang Shelby GT350') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Mustang Shelby GT350\n'
                              'available: Yes\n'
                              'price per day: 1200 ₪ perday\n'
                              'colors: White, Black, Blue\n'
                              'fuel capacity: 61L\n'
                              'top speed: 290 km/h',
                          carimage: 'assets/images/ShelbyGT350.png',
                          images: [
                            'assets/images/ShelbyGT350in.png',
                            'assets/images/ShelbyGT350back.png',
                            'assets/images/ShelbyGT350side.png',
                          ],
                          brand: 'assets/images/mustang.png',
                          name: 'Mustang',
                          background: 'assets/images/Mustangback.png',
                          car: 'Mustang',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Mustang Mach 1') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Mustang Mach 1\n'
                              'available: Yes\n'
                              'price per day: 1000 ₪ perday\n'
                              'colors: Grey, Black, Blue\n'
                              'fuel capacity: 61L\n'
                              'top speed: 270 km/h',
                          carimage: 'assets/images/Mach1.png',
                          images: [
                            'assets/images/Mach1in.png',
                            'assets/images/Mach1back.png',
                            'assets/images/Mach1side.png',
                          ],
                          brand: 'assets/images/mustang.png',
                          name: 'Mustang',
                          background: 'assets/images/Mustangback.png',
                          car: 'Mustang',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Mustang Boss 302') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Mustang Boss 302\n'
                              'available: Yes\n'
                              'price per day: 1100 ₪ perday\n'
                              'colors: Yellow, Black, Blue\n'
                              'fuel capacity: 61L\n'
                              'top speed: 280 km/h',
                          carimage: 'assets/images/Boss302.png',
                          images: [
                            'assets/images/Boss302in.png',
                            'assets/images/Boss302back.png',
                            'assets/images/Boss302side.png',
                          ],
                          brand: 'assets/images/mustang.png',
                          name: 'Mustang',
                          background: 'assets/images/Mustangback.png',
                          car: 'Mustang',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Mustang EcoBoost') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Mustang EcoBoost\n'
                              'available: Yes\n'
                              'price per day: 600 ₪ perday\n'
                              'colors: Red, Black, White\n'
                              'fuel capacity: 61L\n'
                              'top speed: 240 km/h',
                          carimage: 'assets/images/EcoBoost.png',
                          images: [
                            'assets/images/EcoBoostin.png',
                            'assets/images/EcoBoostback.png',
                            'assets/images/EcoBoostside.png',
                          ],
                          brand: 'assets/images/mustang.png',
                          name: 'Mustang',
                          background: 'assets/images/Mustangback.png',
                          car: 'Mustang',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Mustang GT') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Mustang GT\n'
                              'available: Yes\n'
                              'price per day: 900 ₪ perday\n'
                              'colors: Blue, Black, White\n'
                              'fuel capacity: 61L\n'
                              'top speed: 260 km/h',
                          carimage: 'assets/images/MustangGT.png',
                          images: [
                            'assets/images/MustangGTin.png',
                            'assets/images/MustangGTback.png',
                            'assets/images/MustangGTside.png',
                          ],
                          brand: 'assets/images/mustang.png',
                          name: 'Mustang',
                          background: 'assets/images/Mustangback.png',
                          car: 'Mustang',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  }
                },
                child: Container(
                  height: 220,
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.asset(car['image']!, fit: BoxFit.cover),
                        ),
                      ),
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.5),
                              ],
                            ),
                          ),
                        ),
                      ),
                      // Text info
                      Positioned(
                        bottom: 12,
                        left: 12,
                        right: 12,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              car['name']!,
                              style: const TextStyle(
                                fontSize: 22,
                                fontFamily: 'Times New Roman',
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                shadows: [
                                  Shadow(
                                    color: Colors.black87,
                                    offset: Offset(1, 1),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              car['description']!,
                              style: const TextStyle(
                                fontSize: 16,
                                fontFamily: 'Times New Roman',
                                fontStyle: FontStyle.italic,
                                color: Colors.white70,
                                shadows: [
                                  Shadow(
                                    color: Colors.black54,
                                    offset: Offset(1, 1),
                                    blurRadius: 3,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 2),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class Jeep extends StatelessWidget {
  final String status;
  const Jeep({super.key, required this.status});
  final List<Map<String, String>> cars = const [
    {
      'image': 'assets/images/Wrangler.png',
      'name': 'Jeep Wrangler',
      'description': 'Iconic off-road SUV',
    },
    {
      'image': 'assets/images/GrandCherokee..png',
      'name': 'Jeep Grand Cherokee',
      'description': 'Mid-size SUV with comfort and capability',
    },
    {
      'image': 'assets/images/Compass.png',
      'name': 'Jeep Compass',
      'description': 'Smaller SUV with value focus',
    },
    {
      'image': 'assets/images/gladiator.png',
      'name': 'Jeep Gladiator',
      'description': 'Pickup truck with Jeep ruggedness',
    },
    {
      'image': 'assets/images/Renegade.png',
      'name': 'Jeep Renegade',
      'description': 'Subcompact SUV for city use',
    },
    {
      'image': 'assets/images/Wagoneer.png',
      'name': 'Jeep Wagoneer',
      'description': 'Large SUV with luxury features',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () {
            if (status == 'Register') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Register()),
              );
              return;
            } else if (status == 'Customer') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const CustomerSign()),
              );
            } else if (status == 'Employee') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Employeesignin()),
              );
            } else {
                Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const ManagerSign()),
              );
            }
          },
        ),

        backgroundColor: Colors.black,
        title: Row(
          children: [
            Image.asset('assets/images/jeep.png', height: 60, width: 60),
            const SizedBox(width: 10),
            const Text(
              'Jeep',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/Jeepback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: cars.length,
            itemBuilder: (context, index) {
              final car = cars[index];
              return InkWell(
                onTap: () {
                  String model = car['name']!;
                  if (model == 'Jeep Wrangler') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Jeep Wrangler\n'
                              'available: Yes\n'
                              'price per day: 600 ₪ perday\n'
                              'colors: Green, Black, White\n'
                              'fuel capacity: 70L\n'
                              'top speed: 180 km/h',
                          carimage: 'assets/images/Wrangler.png',
                          images: [
                            'assets/images/Wranglerin.png',
                            'assets/images/Wranglerback.png',
                            'assets/images/Wranglerside.png',
                          ],
                          brand: 'assets/images/jeep.png',
                          name: 'Jeep',
                          background: 'assets/images/Jeepback.png',
                          car: 'Jeep',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Jeep Grand Cherokee') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Jeep Grand Cherokee\n'
                              'available: Yes\n'
                              'price per day: 800 ₪ perday\n'
                              'colors: Black, White, Grey\n'
                              'fuel capacity: 93L\n'
                              'top speed: 210 km/h',
                          carimage: 'assets/images/GrandCherokee..png',
                          images: [
                            'assets/images/GrandCherokeein.png',
                            'assets/images/GrandCherokeeback.png',
                            'assets/images/GrandCherokeeside.png',
                          ],
                          brand: 'assets/images/jeep.png',
                          name: 'Jeep',
                          background: 'assets/images/Jeepback.png',
                          car: 'Jeep',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Jeep Compass') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Jeep Compass\n'
                              'available: Yes\n'
                              'price per day: 500 ₪ perday\n'
                              'colors: Red, Black, White\n'
                              'fuel capacity: 60L\n'
                              'top speed: 190 km/h',
                          carimage: 'assets/images/Compass.png',
                          images: [
                            'assets/images/Compassin.png',
                            'assets/images/Compassback.png',
                            'assets/images/Compassside.png',
                          ],
                          brand: 'assets/images/jeep.png',
                          name: 'Jeep',
                          background: 'assets/images/Jeepback.png',
                          car: 'Jeep',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Jeep Gladiator') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Jeep Gladiator\n'
                              'available: Yes\n'
                              'price per day: 900 ₪ perday\n'
                              'colors: Grey, Black, White\n'
                              'fuel capacity: 87L\n'
                              'top speed: 180 km/h',
                          carimage: 'assets/images/gladiator.png',
                          images: [
                            'assets/images/gladiatorin.png',
                            'assets/images/gladiatorback.png',
                            'assets/images/gladiatorside.png',
                          ],
                          brand: 'assets/images/jeep.png',
                          name: 'Jeep',
                          background: 'assets/images/Jeepback.png',
                          car: 'Jeep',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Jeep Renegade') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Jeep Renegade\n'
                              'available: Yes\n'
                              'price per day: 400 ₪ perday\n'
                              'colors: Blue, Black, White\n'
                              'fuel capacity: 60L\n'
                              'top speed: 190 km/h',
                          carimage: 'assets/images/Renegade.png',
                          images: [
                            'assets/images/Renegadein.png',
                            'assets/images/Renegadeback.png',
                            'assets/images/Renegadeside.png',
                          ],
                          brand: 'assets/images/jeep.png',
                          name: 'Jeep',
                          background: 'assets/images/Jeepback.png',
                          car: 'Jeep',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Jeep Wagoneer') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Jeep Wagoneer\n'
                              'available: Yes\n'
                              'price per day: 1000 ₪ perday\n'
                              'colors: White, Black, Grey\n'
                              'fuel capacity: 98L\n'
                              'top speed: 200 km/h',
                          carimage: 'assets/images/Wagoneer.png',
                          images: [
                            'assets/images/Wagoneerin.png',
                            'assets/images/Wagoneerback.png',
                            'assets/images/Wagoneerside.png',
                          ],
                          brand: 'assets/images/jeep.png',
                          name: 'Jeep',
                          background: 'assets/images/Jeepback.png',
                          car: 'Jeep',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  }
                },
                child: Container(
                  height: 220,
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.asset(car['image']!, fit: BoxFit.cover),
                        ),
                      ),
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.5),
                              ],
                            ),
                          ),
                        ),
                      ),
                      // Text info
                      Positioned(
                        bottom: 12,
                        left: 12,
                        right: 12,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              car['name']!,
                              style: const TextStyle(
                                fontSize: 22,
                                fontFamily: 'Times New Roman',
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                shadows: [
                                  Shadow(
                                    color: Colors.black87,
                                    offset: Offset(1, 1),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              car['description']!,
                              style: const TextStyle(
                                fontSize: 16,
                                fontFamily: 'Times New Roman',
                                fontStyle: FontStyle.italic,
                                color: Colors.white70,
                                shadows: [
                                  Shadow(
                                    color: Colors.black54,
                                    offset: Offset(1, 1),
                                    blurRadius: 3,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 2),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class Jaguar extends StatelessWidget {
  final String status;
  const Jaguar({super.key, required this.status});
  final List<Map<String, String>> cars = const [
    {
      'image': 'assets/images/F‑Type.png',
      'name': 'Jaguar F‑Type',
      'description': 'Sporty coupe and convertible',
    },
    {
      'image': 'assets/images/XE.png',
      'name': 'Jaguar XE',
      'description': 'Compact executive sedan',
    },
    {
      'image': 'assets/images/XJ.png',
      'name': 'Jaguar XJ',
      'description': 'Full-size luxury flagship sedan',
    },
    {
      'image': 'assets/images/E‑Pace.png',
      'name': 'Jaguar E‑Pace',
      'description': 'Compact luxury SUV',
    },
    {
      'image': 'assets/images/F‑Pace.png',
      'name': 'Jaguar F‑Pace',
      'description': 'Mid-size luxury SUV',
    },
    {
      'image': 'assets/images/I‑Pace.png',
      'name': 'Jaguar I‑Pace',
      'description': 'Electric performance SUV',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
           onPressed: () {
            if (status == 'Register') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Register()),
              );
              return;
            } else if (status == 'Customer') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const CustomerSign()),
              );
            } else if (status == 'Employee') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Employeesignin()),
              );
            } else {
                Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const ManagerSign()),
              );
            }
          },
          
        ),

        backgroundColor: Colors.black,
        title: Row(
          children: [
            Image.asset('assets/images/Jaguar.png', height: 60, width: 60),
            const SizedBox(width: 10),
            const Text(
              'Jaguar',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/Jaguarback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: cars.length,
            itemBuilder: (context, index) {
              final car = cars[index];
              return InkWell(
                onTap: () {
                  String model = car['name']!;
                  if (model == 'Jaguar F‑Type') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Jaguar F‑Type\n'
                              'available: Yes\n'
                              'price per day: 1500 ₪ perday\n'
                              'colors: Red, Black, White\n'
                              'fuel capacity: 61L\n'
                              'top speed: 300 km/h',
                          carimage: 'assets/images/F‑Type.png',
                          images: [
                            'assets/images/FTypein.png',
                            'assets/images/FTypeback.png',
                            'assets/images/FTypeside.png',
                          ],
                          brand: 'assets/images/Jaguar.png',
                          name: 'Jaguar',
                          background: 'assets/images/Jaguarback.png',
                          car: 'Jaguar',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Jaguar XE') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Jaguar XE\n'
                              'available: Yes\n'
                              'price per day: 900 ₪ perday\n'
                              'colors: Blue, Black, White\n'
                              'fuel capacity: 66L\n'
                              'top speed: 240 km/h',
                          carimage: 'assets/images/XE.png',
                          images: [
                            'assets/images/XEin.png',
                            'assets/images/XEback.png',
                            'assets/images/XEside.png',
                          ],
                          brand: 'assets/images/Jaguar.png',
                          name: 'Jaguar',
                          background: 'assets/images/Jaguarback.png',
                          car: 'Jaguar',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Jaguar XJ') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Jaguar XJ\n'
                              'available: Yes\n'
                              'price per day: 1300 ₪ perday\n'
                              'colors: Black, White, Grey\n'
                              'fuel capacity: 70L\n'
                              'top speed: 250 km/h',
                          carimage: 'assets/images/XJ.png',
                          images: [
                            'assets/images/XJin.png',
                            'assets/images/XJback.png',
                            'assets/images/XJside.png',
                          ],
                          brand: 'assets/images/Jaguar.png',
                          name: 'Jaguar',
                          background: 'assets/images/Jaguarback.png',
                          car: 'Jaguar',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Jaguar E‑Pace') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Jaguar E‑Pace\n'
                              'available: Yes\n'
                              'price per day: 800 ₪ perday\n'
                              'colors: Red, Black, White\n'
                              'fuel capacity: 54L\n'
                              'top speed: 220 km/h',
                          carimage: 'assets/images/E‑Pace.png',
                          images: [
                            'assets/images/EPacein.png',
                            'assets/images/EPacebook.png',
                            'assets/images/EPaceside.png',
                          ],
                          brand: 'assets/images/Jaguar.png',
                          name: 'Jaguar',
                          background: 'assets/images/Jaguarback.png',
                          car: 'Jaguar',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Jaguar F‑Pace') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Jaguar F‑Pace\n'
                              'available: Yes\n'
                              'price per day: 1000 ₪ perday\n'
                              'colors: Blue, Black, White\n'
                              'fuel capacity: 70L\n'
                              'top speed: 240 km/h',
                          carimage: 'assets/images/F‑Pace.png',
                          images: [
                            'assets/images/FPacein.png',
                            'assets/images/FPaceback.png',
                            'assets/images/FPaceside.png',
                          ],
                          brand: 'assets/images/Jaguar.png',
                          name: 'Jaguar',
                          background: 'assets/images/Jaguarback.png',
                          car: 'Jaguar',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Jaguar I‑Pace') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Jaguar I‑Pace\n'
                              'available: Yes\n'
                              'price per day: 1200 ₪ perday\n'
                              'colors: White, Black, Silver\n'
                              'battery capacity: 90 kWh\n'
                              'top speed: 200 km/h',
                          carimage: 'assets/images/I‑Pace.png',
                          images: [
                            'assets/images/IPacein.png',
                            'assets/images/IPaceback.png',
                            'assets/images/IPaceside.png',
                          ],
                          brand: 'assets/images/Jaguar.png',
                          name: 'Jaguar',
                          background: 'assets/images/Jaguarback.png',
                          car: 'Jaguar',
                          status: status, // pass variable directlyq
                        ),
                      ),
                    );
                  }
                },
                child: Container(
                  height: 220,
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.asset(car['image']!, fit: BoxFit.cover),
                        ),
                      ),
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.5),
                              ],
                            ),
                          ),
                        ),
                      ),
                      // Text info
                      Positioned(
                        bottom: 12,
                        left: 12,
                        right: 12,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              car['name']!,
                              style: const TextStyle(
                                fontSize: 22,
                                fontFamily: 'Times New Roman',
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                shadows: [
                                  Shadow(
                                    color: Colors.black87,
                                    offset: Offset(1, 1),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              car['description']!,
                              style: const TextStyle(
                                fontSize: 16,
                                fontFamily: 'Times New Roman',
                                fontStyle: FontStyle.italic,
                                color: Colors.white70,
                                shadows: [
                                  Shadow(
                                    color: Colors.black54,
                                    offset: Offset(1, 1),
                                    blurRadius: 3,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 2),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class Dodge extends StatelessWidget {
  final String status;
  const Dodge({super.key, required this.status});
  final List<Map<String, String>> cars = const [
    {
      'image': 'assets/images/Charge.png',
      'name': 'Dodge Charger',
      'description': 'Full-size performance sedan',
    },
    {
      'image': 'assets/images/Challenger.png',
      'name': 'Dodge Challenger',
      'description': 'Classic muscle coupe with V8 options',
    },
    {
      'image': 'assets/images/Journey.png',
      'name': 'Dodge Journey',
      'description': 'Value-focused family SUV',
    },
    {
      'image': 'assets/images/Ram1500.png',
      'name': 'Dodge Ram 1500',
      'description': 'Full-size pickup truck with strong performance',
    },
    {
      'image': 'assets/images/DodgeDart.png',
      'name': 'Dodge Dart',
      'description': 'Compact sedan for daily driving',
    },
    {
      'image': 'assets/images/DodgeViper.png',
      'name': 'Dodge Viper',
      'description': 'Iconic V10 sports car',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () {
            if (status == 'Register') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Register()),
              );
              return;
            } else if (status == 'Customer') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const CustomerSign()),
              );
            } else if (status == 'Employee') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Employeesignin()),
              );
            } else {
                Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const ManagerSign()),
              );
            }
          },
        ),

        backgroundColor: Colors.black,
        title: Row(
          children: [
            Image.asset('assets/images/dodge.png', height: 60, width: 60),
            const SizedBox(width: 10),
            const Text(
              'Dodge',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/Dodgeback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: cars.length,
            itemBuilder: (context, index) {
              final car = cars[index];
              return InkWell(
                onTap: () {
                  String model = car['name']!;
                  if (model == 'Dodge Charger') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Dodge Charger\n'
                              'available: Yes\n'
                              'price per day: 1100 ₪ perday\n'
                              'colors: Black, White, Red\n'
                              'fuel capacity: 70L\n'
                              'top speed: 290 km/h',
                          carimage: 'assets/images/Charge.png',
                          images: [
                            'assets/images/Chargerin.png',
                            'assets/images/Chargerback.png',
                            'assets/images/Chargerside.png',
                          ],
                          brand: 'assets/images/dodge.png',
                          name: 'Dodge',
                          background: 'assets/images/Dodgeback.png',
                          car: 'Dodge',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Dodge Challenger') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Dodge Challenger\n'
                              'available: Yes\n'
                              'price per day: 1200 ₪ perday\n'
                              'colors: Red, Black, White\n'
                              'fuel capacity: 72L\n'
                              'top speed: 320 km/h',
                          carimage: 'assets/images/Challenger.png',
                          images: [
                            'assets/images/Challengerin.png',
                            'assets/images/Challengerback.png',
                            'assets/images/Challengerside.png',
                          ],
                          brand: 'assets/images/dodge.png',
                          name: 'Dodge',
                          background: 'assets/images/Dodgeback.png',
                          car: 'Dodge',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Dodge Journey') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Dodge Journey\n'
                              'available: Yes\n'
                              'price per day: 700 ₪ perday\n'
                              'colors: Grey, Black, White\n'
                              'fuel capacity: 64L\n'
                              'top speed: 200 km/h',
                          carimage: 'assets/images/Journey.png',
                          images: [
                            'assets/images/Journeyin.png',
                            'assets/images/Journeyback.png',
                            'assets/images/Journeyside.png',
                          ],
                          brand: 'assets/images/dodge.png',
                          name: 'Dodge',
                          background: 'assets/images/Dodgeback.png',
                          car: 'Dodge',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Dodge Ram 1500') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Dodge Ram 1500\n'
                              'available: Yes\n'
                              'price per day: 1300 ₪ perday\n'
                              'colors: White, Black, Silver\n'
                              'fuel capacity: 98L\n'
                              'top speed: 210 km/h',
                          carimage: 'assets/images/Ram1500.png',
                          images: [
                            'assets/images/Ram1500in.png',
                            'assets/images/Ram1500back.png',
                            'assets/images/Ram1500side.png',
                          ],
                          brand: 'assets/images/dodge.png',
                          name: 'Dodge',
                          background: 'assets/images/Dodgeback.png',
                          car: 'Dodge',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  } else if (model == 'Dodge Dart') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Dodge Dart\n'
                              'available: Yes\n'
                              'price per day: 600 ₪ perday\n'
                              'colors: Blue, Black, White\n'
                              'fuel capacity: 50L\n'
                              'top speed: 210 km/h',
                          carimage: 'assets/images/DodgeDart.png',
                          images: [
                            'assets/images/Dartin.png',
                            'assets/images/Dartback.png',
                            'assets/images/Dartside.png',
                          ],
                          brand: 'assets/images/dodge.png',
                          name: 'Dodge',
                          background: 'assets/images/Dodgeback.png',
                          car: 'Dodge',
                          status: status, // pass variable directly
                        ),
                      ),
                    );
                  }
                },
                child: Container(
                  height: 220,
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.asset(car['image']!, fit: BoxFit.cover),
                        ),
                      ),
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.5),
                              ],
                            ),
                          ),
                        ),
                      ),
                      // Text info
                      Positioned(
                        bottom: 12,
                        left: 12,
                        right: 12,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              car['name']!,
                              style: const TextStyle(
                                fontSize: 22,
                                fontFamily: 'Times New Roman',
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                shadows: [
                                  Shadow(
                                    color: Colors.black87,
                                    offset: Offset(1, 1),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              car['description']!,
                              style: const TextStyle(
                                fontSize: 16,
                                fontFamily: 'Times New Roman',
                                fontStyle: FontStyle.italic,
                                color: Colors.white70,
                                shadows: [
                                  Shadow(
                                    color: Colors.black54,
                                    offset: Offset(1, 1),
                                    blurRadius: 3,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 2),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class Chevrolet extends StatelessWidget {
  final String status;
  const Chevrolet({super.key, required this.status});
  final List<Map<String, String>> cars = const [
    {
      'image': 'assets/images/ChevroletCamaro.png',
      'name': 'Chevrolet Camaro',
      'description': 'Muscle car with performance focus',
    },
    {
      'image': 'assets/images/ChevroletCorvette.png',
      'name': 'Chevrolet Corvette',
      'description': 'Sports car with high performance',
    },
    {
      'image': 'assets/images/Silverad.png',
      'name': 'Chevrolet Silverado',
      'description': 'Best-selling full-size pickup',
    },
    {
      'image': 'assets/images/Tahoe.png',
      'name': 'Chevrolet Tahoe',
      'description': 'Large SUV with family space',
    },

    {
      'image': 'assets/images/Impala.png',
      'name': 'Chevrolet Impala 1964',
      'description': 'Classic full-size sedan',
    },
    {
      'image': 'assets/images/Cruze.png',
      'name': 'Chevrolet Cruze',
      'description': 'Compact car for daily use',
    },
    {
      'image': 'assets/images/Blazer.png',
      'name': 'Chevrolet Blazer',
      'description': 'Mid-size SUV with sporty look',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
            onPressed: () {
            if (status == 'Register') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Register()),
              );
              return;
            } else if (status == 'Customer') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const CustomerSign()),
              );
            } else if (status == 'Employee') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Employeesignin()),
              );
            } else {
                Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const ManagerSign()),
              );
            }
          },
        ),

        backgroundColor: Colors.black,
        title: Row(
          children: [
            Image.asset('assets/images/chevrolet.png', height: 60, width: 60),
            const SizedBox(width: 10),
            const Text(
              'Chevrolet',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/Chevroletback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: cars.length,
            itemBuilder: (context, index) {
              final car = cars[index];
              return InkWell(
                onTap: () {
                  String model = car['name']!;
                  if (model == 'Chevrolet Camaro') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Chevrolet Camaro\n'
                              'available: Yes\n'
                              'price per day: 1150 ₪ perday\n'
                              'colors: Yellow, Black, White\n'
                              'fuel capacity: 62L\n'
                              'top speed: 290 km/h',
                          carimage: 'assets/images/ChevroletCamaro.png',
                          images: [
                            'assets/images/CamaroIn.png',
                            'assets/images/CamaroBack.png',
                            'assets/images/CamaroSide.png',
                          ],
                          brand: 'assets/images/chevrolet.png',
                          name: 'Chevrolet',
                          background: 'assets/images/Chevroletback.png',
                          car: 'Chevrolet',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Chevrolet Corvette') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Chevrolet Corvette\n'
                              'available: Yes\n'
                              'price per day: 1600 ₪ perday\n'
                              'colors: Red, Black, White\n'
                              'fuel capacity: 61L\n'
                              'top speed: 320 km/h',
                          carimage: 'assets/images/ChevroletCorvette.png',
                          images: [
                            'assets/images/CorvetteIn.png',
                            'assets/images/CorvetteBack.png',
                            'assets/images/CorvetteSide.png',
                          ],
                          brand: 'assets/images/chevrolet.png',
                          name: 'Chevrolet',
                          background: 'assets/images/Chevroletback.png',
                          car: 'Chevrolet',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Chevrolet Silverado') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Chevrolet Silverado\n'
                              'available: Yes\n'
                              'price per day: 1400 ₪ perday\n'
                              'colors: Silver, Black, White\n'
                              'fuel capacity: 98L\n'
                              'top speed: 210 km/h',
                          carimage: 'assets/images/Silverad.png',
                          images: [
                            'assets/images/SilveradoIn.png',
                            'assets/images/SilveradoBack.png',
                            'assets/images/SilveradoSide.png',
                          ],
                          brand: 'assets/images/chevrolet.png',
                          name: 'Chevrolet',
                          background: 'assets/images/Chevroletback.png',
                          car: 'Chevrolet',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Chevrolet Tahoe') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Chevrolet Tahoe\n'
                              'available: Yes\n'
                              'price per day: 1300 ₪ perday\n'
                              'colors: Black, White, Grey\n'
                              'fuel capacity: 98L\n'
                              'top speed: 200 km/h',
                          carimage: 'assets/images/Tahoe.png',
                          images: [
                            'assets/images/TahoeIn.png',
                            'assets/images/TahoeBack.png',
                            'assets/images/TahoeSide.png',
                          ],
                          brand: 'assets/images/chevrolet.png',
                          name: 'Chevrolet',
                          background: 'assets/images/Chevroletback.png',
                          car: 'Chevrolet',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Chevrolet Impala') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Chevrolet Impala\n'
                              'available: Yes\n'
                              'price per day: 900 ₪ perday\n'
                              'colors: Blue, Black, White\n'
                              'fuel capacity: 70L\n'
                              'top speed: 220 km/h',
                          carimage: 'assets/images/Impala.png',
                          images: [
                            'assets/images/ImpalaIn.png',
                            'assets/images/ImpalaBack.png',
                            'assets/images/ImpalaSide.png',
                          ],
                          brand: 'assets/images/chevrolet.png',
                          name: 'Chevrolet',
                          background: 'assets/images/Chevroletback.png',
                          car: 'Chevrolet',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Chevrolet Cruze') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Chevrolet Cruze\n'
                              'available: Yes\n'
                              'price per day: 800 ₪ perday\n'
                              'colors: Red, Black, White\n'
                              'fuel capacity: 52L\n'
                              'top speed: 200 km/h',
                          carimage: 'assets/images/Cruze.png',
                          images: [
                            'assets/images/CruzeIn.png',
                            'assets/images/CruzeBack.png',
                            'assets/images/CruzeSide.png',
                          ],
                          brand: 'assets/images/chevrolet.png',
                          name: 'Chevrolet',
                          background: 'assets/images/Chevroletback.png',
                          car: 'Chevrolet',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Chevrolet Blazer') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Chevrolet Blazer\n'
                              'available: Yes\n'
                              'price per day: 950 ₪ perday\n'
                              'colors: Grey, Black, White\n'
                              'fuel capacity: 70L\n'
                              'top speed: 210 km/h',
                          carimage: 'assets/images/Blazer.png',
                          images: [
                            'assets/images/BlazerIn.png',
                            'assets/images/BlazerBack.png',
                            'assets/images/BlazerSide.png',
                          ],
                          brand: 'assets/images/chevrolet.png',
                          name: 'Chevrolet',
                          background: 'assets/images/Chevroletback.png',
                          car: 'Chevrolet',
                          status: status,
                        ),
                      ),
                    );
                  }
                },
                child: Container(
                  height: 220,
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.asset(car['image']!, fit: BoxFit.cover),
                        ),
                      ),
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.5),
                              ],
                            ),
                          ),
                        ),
                      ),
                      // Text info
                      Positioned(
                        bottom: 12,
                        left: 12,
                        right: 12,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              car['name']!,
                              style: const TextStyle(
                                fontSize: 22,
                                fontFamily: 'Times New Roman',
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                shadows: [
                                  Shadow(
                                    color: Colors.black87,
                                    offset: Offset(1, 1),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              car['description']!,
                              style: const TextStyle(
                                fontSize: 16,
                                fontFamily: 'Times New Roman',
                                fontStyle: FontStyle.italic,
                                color: Colors.white70,
                                shadows: [
                                  Shadow(
                                    color: Colors.black54,
                                    offset: Offset(1, 1),
                                    blurRadius: 3,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 2),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class Honda extends StatelessWidget {
  final String status;
  const Honda({super.key, required this.status});
  final List<Map<String, String>> cars = const [
    {
      'image': 'assets/images/Civic.png',
      'name': 'Honda Civic',
      'description': 'Compact car with reliability',
    },
    {
      'image': 'assets/images/Accord.png',
      'name': 'Honda Accord',
      'description': 'Mid-size sedan with balanced performance',
    },
    {
      'image': 'assets/images/CR‑V.png',
      'name': 'Honda CR‑V',
      'description': 'Compact SUV with utility',
    },
    {
      'image': 'assets/images/HR‑V.png',
      'name': 'Honda HR‑V',
      'description': 'Smaller SUV for city driving',
    },
    {
      'image': 'assets/images/Pilot.png',
      'name': 'Honda Pilot',
      'description': 'Three-row family SUV',
    },
    {
      'image': 'assets/images/Ridgeline.png',
      'name': 'Honda Ridgeline',
      'description': 'Pickup with car-like ride',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
           onPressed: () {
            if (status == 'Register') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Register()),
              );
              return;
            } else if (status == 'Customer') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const CustomerSign()),
              );
            } else if (status == 'Employee') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Employeesignin()),
              );
            } else {
                Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const ManagerSign()),
              );
            }
          },
        ),

        backgroundColor: Colors.black,
        title: Row(
          children: [
            Image.asset('assets/images/honda.png', height: 60, width: 60),
            const SizedBox(width: 10),
            const Text(
              'Honda',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/Hondaback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: cars.length,
            itemBuilder: (context, index) {
              final car = cars[index];
              return InkWell(
                onTap: () {
                  String model = car['name']!;
                  if (model == 'Honda Civic') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Honda Civic\n'
                              'available: Yes\n'
                              'price per day: 850 ₪ perday\n'
                              'colors: Blue, Black, White\n'
                              'fuel capacity: 47L\n'
                              'top speed: 200 km/h',
                          carimage: 'assets/images/Civic.png',
                          images: [
                            'assets/images/CivicIn.png',
                            'assets/images/CivicBack.png',
                            'assets/images/CivicSide.png',
                          ],
                          brand: 'assets/images/honda.png',
                          name: 'Honda',
                          background: 'assets/images/Hondaback.png',
                          car: 'Honda',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Honda Accord') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Honda Accord\n'
                              'available: Yes\n'
                              'price per day: 950 ₪ perday\n'
                              'colors: Silver, Black, White\n'
                              'fuel capacity: 56L\n'
                              'top speed: 220 km/h',
                          carimage: 'assets/images/Accord.png',
                          images: [
                            'assets/images/AccordIn.png',
                            'assets/images/AccordBack.png',
                            'assets/images/AccordSide.png',
                          ],
                          brand: 'assets/images/honda.png',
                          name: 'Honda',
                          background: 'assets/images/Hondaback.png',
                          car: 'Honda',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Honda CR‑V') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Honda CR‑V\n'
                              'available: Yes\n'
                              'price per day: 1000 ₪ perday\n'
                              'colors: White, Black, Grey\n'
                              'fuel capacity: 57L\n'
                              'top speed: 210 km/h',
                          carimage: 'assets/images/CR‑V.png',
                          images: [
                            'assets/images/CRVIn.png',
                            'assets/images/CRVBack.png',
                            'assets/images/CRVSide.png',
                          ],
                          brand: 'assets/images/honda.png',
                          name: 'Honda',
                          background: 'assets/images/Hondaback.png',
                          car: 'Honda',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Honda HR‑V') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Honda HR‑V\n'
                              'available: Yes\n'
                              'price per day: 900 ₪ perday\n'
                              'colors: Red, Black, White\n'
                              'fuel capacity: 50L\n'
                              'top speed: 190 km/h',
                          carimage: 'assets/images/HR‑V.png',
                          images: [
                            'assets/images/HRVIn.png',
                            'assets/images/HRVBack.png',
                            'assets/images/HRVSide.png',
                          ],
                          brand: 'assets/images/honda.png',
                          name: 'Honda',
                          background: 'assets/images/Hondaback.png',
                          car: 'Honda',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Honda Pilot') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Honda Pilot\n'
                              'available: Yes\n'
                              'price per day: 1200 ₪ perday\n'
                              'colors: Grey, Black, White\n'
                              'fuel capacity: 70L\n'
                              'top speed: 200 km/h',
                          carimage: 'assets/images/Pilot.png',
                          images: [
                            'assets/images/PilotIn.png',
                            'assets/images/PilotBack.png',
                            'assets/images/PilotSide.png',
                          ],
                          brand: 'assets/images/honda.png',
                          name: 'Honda',
                          background: 'assets/images/Hondaback.png',
                          car: 'Honda',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Honda Ridgeline') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Honda Ridgeline\n'
                              'available: Yes\n'
                              'price per day: 1300 ₪ perday\n'
                              'colors: White, Black, Silver\n'
                              'fuel capacity: 70L\n'
                              'top speed: 190 km/h',
                          carimage: 'assets/images/Ridgeline.png',
                          images: [
                            'assets/images/RidgelineIn.png',
                            'assets/images/RidgelineBack.png',
                            'assets/images/RidgelineSide.png',
                          ],
                          brand: 'assets/images/honda.png',
                          name: 'Honda',
                          background: 'assets/images/Hondaback.png',
                          car: 'Honda',
                          status: status,
                        ),
                      ),
                    );
                  }
                },
                child: Container(
                  height: 220,
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.asset(car['image']!, fit: BoxFit.cover),
                        ),
                      ),
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.5),
                              ],
                            ),
                          ),
                        ),
                      ),
                      // Text info
                      Positioned(
                        bottom: 12,
                        left: 12,
                        right: 12,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              car['name']!,
                              style: const TextStyle(
                                fontSize: 22,
                                fontFamily: 'Times New Roman',
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                shadows: [
                                  Shadow(
                                    color: Colors.black87,
                                    offset: Offset(1, 1),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              car['description']!,
                              style: const TextStyle(
                                fontSize: 16,
                                fontFamily: 'Times New Roman',
                                fontStyle: FontStyle.italic,
                                color: Colors.white70,
                                shadows: [
                                  Shadow(
                                    color: Colors.black54,
                                    offset: Offset(1, 1),
                                    blurRadius: 3,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 2),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class Toyota extends StatelessWidget {
  final String status;
  const Toyota({super.key, required this.status});
  final List<Map<String, String>> cars = const [
    {
      'image': 'assets/images/Supra.png',
      'name': 'Toyota Supra',
      'description': 'Sports car with sharp performance',
    },
    {
      'image': 'assets/images/LandCruiser.png',
      'name': 'Toyota Land Cruiser',
      'description': 'Legendary rugged SUV',
    },
    {
      'image': 'assets/images/RAV4.png',
      'name': 'Toyota RAV4',
      'description': 'Compact SUV with versatility',
    },
    {
      'image': 'assets/images/Highlander.png',
      'name': 'Toyota Highlander',
      'description': 'Three-row family SUV',
    },
    {
      'image': 'assets/images/Tacoma.png',
      'name': 'Toyota Tacoma',
      'description': 'Mid-size pickup with off-road strength',
    },
    {
      'image': 'assets/images/4Runner.png',
      'name': 'Toyota 4Runner',
      'description': 'SUV with strong off-road capability',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
           onPressed: () {
            if (status == 'Register') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Register()),
              );
              return;
            } else if (status == 'Customer') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const CustomerSign()),
              );
            } else if (status == 'Employee') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Employeesignin()),
              );
            } else {
                Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const ManagerSign()),
              );
            }
          },
        ),

        backgroundColor: Colors.black,
        title: Row(
          children: [
            Image.asset('assets/images/toyota.png', height: 60, width: 60),
            const SizedBox(width: 10),
            const Text(
              'Toyota',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/Toyotaback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: cars.length,
            itemBuilder: (context, index) {
              final car = cars[index];
              return InkWell(
                onTap: () {
                  String model = car['name']!;
                  if (model == 'Toyota Supra') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Toyota Supra\n'
                              'available: Yes\n'
                              'price per day: 1500 ₪ perday\n'
                              'colors: Red, Black, White\n'
                              'fuel capacity: 61L\n'
                              'top speed: 250 km/h',
                          carimage: 'assets/images/Supra.png',
                          images: [
                            'assets/images/SupraIn.png',
                            'assets/images/SupraBack.png',
                            'assets/images/SupraSide.png',
                          ],
                          brand: 'assets/images/toyota.png',
                          name: 'Toyota',
                          background: 'assets/images/Toyotaback.png',
                          car: 'Toyota',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Toyota Land Cruiser') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Toyota Land Cruiser\n'
                              'available: Yes\n'
                              'price per day: 1400 ₪ perday\n'
                              'colors: White, Black, Grey\n'
                              'fuel capacity: 93L\n'
                              'top speed: 210 km/h',
                          carimage: 'assets/images/LandCruiser.png',
                          images: [
                            'assets/images/LandCruiserIn.png',
                            'assets/images/LandCruiserBack.png',
                            'assets/images/LandCruiserSide.png',
                          ],
                          brand: 'assets/images/toyota.png',
                          name: 'Toyota',
                          background: 'assets/images/Toyotaback.png',
                          car: 'Toyota',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Toyota RAV4') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Toyota RAV4\n'
                              'available: Yes\n'
                              'price per day: 900 ₪ perday\n'
                              'colors: Blue, Black, White\n'
                              'fuel capacity: 57L\n'
                              'top speed: 200 km/h',
                          carimage: 'assets/images/RAV4.png',
                          images: [
                            'assets/images/RAV4In.png',
                            'assets/images/RAV4Back.png',
                            'assets/images/RAV4Side.png',
                          ],
                          brand: 'assets/images/toyota.png',
                          name: 'Toyota',
                          background: 'assets/images/Toyotaback.png',
                          car: 'Toyota',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Toyota Highlander') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Toyota Highlander\n'
                              'available: Yes\n'
                              'price per day: 1100 ₪ perday\n'
                              'colors: Grey, Black, White\n'
                              'fuel capacity: 72L\n'
                              'top speed: 210 km/h',
                          carimage: 'assets/images/Highlander.png',
                          images: [
                            'assets/images/HighlanderIn.png',
                            'assets/images/HighlanderBack.png',
                            'assets/images/HighlanderSide.png',
                          ],
                          brand: 'assets/images/toyota.png',
                          name: 'Toyota',
                          background: 'assets/images/Toyotaback.png',
                          car: 'Toyota',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Toyota Tacoma') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Toyota Tacoma\n'
                              'available: Yes\n'
                              'price per day: 1300 ₪ perday\n'
                              'colors: White, Black, Silver\n'
                              'fuel capacity: 80L\n'
                              'top speed: 190 km/h',
                          carimage: 'assets/images/Tacoma.png',
                          images: [
                            'assets/images/TacomaIn.png',
                            'assets/images/TacomaBack.png',
                            'assets/images/TacomaSide.png',
                          ],
                          brand: 'assets/images/toyota.png',
                          name: 'Toyota',
                          background: 'assets/images/Toyotaback.png',
                          car: 'Toyota',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Toyota 4Runner') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Toyota 4Runner\n'
                              'available: Yes\n'
                              'price per day: 1200 ₪ perday\n'
                              'colors: Grey, Black, White\n'
                              'fuel capacity: 87L\n'
                              'top speed: 200 km/h',
                          carimage: 'assets/images/4Runner.png',
                          images: [
                            'assets/images/4RunnerIn.png',
                            'assets/images/4RunnerBack.png',
                            'assets/images/4RunnerSide.png',
                          ],
                          brand: 'assets/images/toyota.png',
                          name: 'Toyota',
                          background: 'assets/images/Toyotaback.png',
                          car: 'Toyota',
                          status: status,
                        ),
                      ),
                    );
                  }
                },
                child: Container(
                  height: 220,
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.asset(car['image']!, fit: BoxFit.cover),
                        ),
                      ),
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.5),
                              ],
                            ),
                          ),
                        ),
                      ),
                      // Text info
                      Positioned(
                        bottom: 12,
                        left: 12,
                        right: 12,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              car['name']!,
                              style: const TextStyle(
                                fontSize: 22,
                                fontFamily: 'Times New Roman',
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                shadows: [
                                  Shadow(
                                    color: Colors.black87,
                                    offset: Offset(1, 1),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              car['description']!,
                              style: const TextStyle(
                                fontSize: 16,
                                fontFamily: 'Times New Roman',
                                fontStyle: FontStyle.italic,
                                color: Colors.white70,
                                shadows: [
                                  Shadow(
                                    color: Colors.black54,
                                    offset: Offset(1, 1),
                                    blurRadius: 3,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 2),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class Kia extends StatelessWidget {
  final String status;
  const Kia({super.key, required this.status});
  final List<Map<String, String>> cars = const [
    {
      'image': 'assets/images/Sportage.png',
      'name': 'Kia Sportage',
      'description': 'Compact SUV with versatility',
    },
    {
      'image': 'assets/images/Sorento.png',
      'name': 'Kia Sorento',
      'description': 'Three-row family SUV',
    },
    {
      'image': 'assets/images/Rio.png',
      'name': 'Kia Rio',
      'description': 'Compact car with efficient performance',
    },
    {
      'image': 'assets/images/Seltos.png',
      'name': 'Kia Seltos',
      'description': 'Small SUV with modern design',
    },
    {
      'image': 'assets/images/Stinger.png',
      'name': 'Kia Stinger',
      'description': 'Sports sedan with sharp performance',
    },
    {
      'image': 'assets/images/Soul.png',
      'name': 'Kia Soul',
      'description': 'Unique compact crossover',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () {
            if (status == 'Register') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Register()),
              );
              return;
            } else if (status == 'Customer') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const CustomerSign()),
              );
            } else if (status == 'Employee') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Employeesignin()),
              );
            } else {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const ManagerSign()),
              );
            }
          },
        ),

        backgroundColor: Colors.black,
        title: Row(
          children: [
            Image.asset('assets/images/kia.png', height: 60, width: 60),
            const SizedBox(width: 10),
            const Text(
              'Kia',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/Kiaback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: cars.length,
            itemBuilder: (context, index) {
              final car = cars[index];
              return InkWell(
                onTap: () {
                  String model = car['name']!;
                  if (model == 'Kia Sportage') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Kia Sportage\n'
                              'available: Yes\n'
                              'price per day: 900 ₪ perday\n'
                              'colors: White, Black, Grey\n'
                              'fuel capacity: 62L\n'
                              'top speed: 190 km/h',
                          carimage: 'assets/images/Sportage.png',
                          images: [
                            'assets/images/SportageIn.png',
                            'assets/images/SportageBack.png',
                            'assets/images/SportageSide.png',
                          ],
                          brand: 'assets/images/kia.png',
                          name: 'Kia',
                          background: 'assets/images/Kiaback.png',
                          car: 'Kia',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Kia Sorento') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Kia Sorento\n'
                              'available: Yes\n'
                              'price per day: 1100 ₪ perday\n'
                              'colors: Blue, Black, White\n'
                              'fuel capacity: 71L\n'
                              'top speed: 200 km/h',
                          carimage: 'assets/images/Sorento.png',
                          images: [
                            'assets/images/SorentoIn.png',
                            'assets/images/SorentoBack.png',
                            'assets/images/SorentoSide.png',
                          ],
                          brand: 'assets/images/kia.png',
                          name: 'Kia',
                          background: 'assets/images/Kiaback.png',
                          car: 'Kia',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Kia Rio') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Kia Rio\n'
                              'available: Yes\n'
                              'price per day: 800 ₪ perday\n'
                              'colors: Red, Black, White\n'
                              'fuel capacity: 45L\n'
                              'top speed: 180 km/h',
                          carimage: 'assets/images/Rio.png',
                          images: [
                            'assets/images/RioIn.png',
                            'assets/images/RioBack.png',
                            'assets/images/RioSide.png',
                          ],
                          brand: 'assets/images/kia.png',
                          name: 'Kia',
                          background: 'assets/images/Kiaback.png',
                          car: 'Kia',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Kia Seltos') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Kia Seltos\n'
                              'available: Yes\n'
                              'price per day: 950 ₪ perday\n'
                              'colors: Grey, Black, White\n'
                              'fuel capacity: 60L\n'
                              'top speed: 195 km/h',
                          carimage: 'assets/images/Seltos.png',
                          images: [
                            'assets/images/SeltosIn.png',
                            'assets/images/SeltosBack.png',
                            'assets/images/SeltosSide.png',
                          ],
                          brand: 'assets/images/kia.png',
                          name: 'Kia',
                          background: 'assets/images/Kiaback.png',
                          car: 'Kia',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Kia Stinger') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Kia Stinger\n'
                              'available: Yes\n'
                              'price per day: 1200 ₪ perday\n'
                              'colors: Red, Black, White\n'
                              'fuel capacity: 60L\n'
                              'top speed: 240 km/h',
                          carimage: 'assets/images/Stinger.png',
                          images: [
                            'assets/images/StingerIn.png',
                            'assets/images/StingerBack.png',
                            'assets/images/StingerSide.png',
                          ],
                          brand: 'assets/images/kia.png',
                          name: 'Kia',
                          background: 'assets/images/Kiaback.png',
                          car: 'Kia',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Kia Soul') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Kia Soul\n'
                              'available: Yes\n'
                              'price per day: 850 ₪ perday\n'
                              'colors: Blue, Black, White\n'
                              'fuel capacity: 50L\n'
                              'top speed: 185 km/h',
                          carimage: 'assets/images/Soul.png',
                          images: [
                            'assets/images/SoulIn.png',
                            'assets/images/SoulBack.png',
                            'assets/images/SoulSide.png',
                          ],
                          brand: 'assets/images/kia.png',
                          name: 'Kia',
                          background: 'assets/images/Kiaback.png',
                          car: 'Kia',
                          status: status,
                        ),
                      ),
                    );
                  }
                },
                child: Container(
                  height: 220,
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.asset(car['image']!, fit: BoxFit.cover),
                        ),
                      ),
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.5),
                              ],
                            ),
                          ),
                        ),
                      ),
                      // Text info
                      Positioned(
                        bottom: 12,
                        left: 12,
                        right: 12,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              car['name']!,
                              style: const TextStyle(
                                fontSize: 22,
                                fontFamily: 'Times New Roman',
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                shadows: [
                                  Shadow(
                                    color: Colors.black87,
                                    offset: Offset(1, 1),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              car['description']!,
                              style: const TextStyle(
                                fontSize: 16,
                                fontFamily: 'Times New Roman',
                                fontStyle: FontStyle.italic,
                                color: Colors.white70,
                                shadows: [
                                  Shadow(
                                    color: Colors.black54,
                                    offset: Offset(1, 1),
                                    blurRadius: 3,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 2),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class Ford extends StatelessWidget {
  final String status;
  const Ford({super.key, required this.status});
  final List<Map<String, String>> cars = const [
    {
      'image': 'assets/images/F‑150.png',
      'name': 'Ford F‑150',
      'description': 'Best-selling full-size pickup',
    },
    {
      'image': 'assets/images/Explorer.png',
      'name': 'Ford Explorer',
      'description': 'Mid-size SUV with family focus',
    },
    {
      'image': 'assets/images/Escape.png',
      'name': 'Ford Escape',
      'description': 'Compact SUV with efficiency',
    },
    {
      'image': 'assets/images/Ranger.png',
      'name': 'Ford Ranger',
      'description': 'Mid-size pickup with rugged use',
    },
    {
      'image': 'assets/images/Bronco.png',
      'name': 'Ford Bronco',
      'description': 'Off-road SUV with retro style',
    },
    {
      'image': 'assets/images/Fusion.png',
      'name': 'Ford Fusion',
      'description': 'Mid-size sedan with comfort and tech',
    },
    {
      'image': 'assets/images/Edge.png',
      'name': 'Ford Edge',
      'description': 'Two-row SUV with balanced features',
    },
    {
      'image': 'assets/images/Expedition.png',
      'name': 'Ford Expedition',
      'description': 'Large SUV with strong towing capability',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () {
            if (status == 'Register') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Register()),
              );
              return;
            } else if (status == 'Customer') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const CustomerSign()),
              );
            } else if (status == 'Employee') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Employeesignin()),
              );
            } else {
                Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const ManagerSign()),
              );
            }
          },
        ),

        backgroundColor: Colors.black,
        title: Row(
          children: [
            Image.asset('assets/images/ford.png', height: 60, width: 60),
            const SizedBox(width: 10),
            const Text(
              'Ford',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/fordback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: cars.length,
            itemBuilder: (context, index) {
              final car = cars[index];
              return InkWell(
                onTap: () {
                  String model = car['name']!;
                  if (model == 'Ford F‑150') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Ford F‑150\n'
                              'available: Yes\n'
                              'price per day: 1300 ₪ perday\n'
                              'colors: White, Black, Silver\n'
                              'fuel capacity: 136L\n'
                              'top speed: 180 km/h',
                          carimage: 'assets/images/F‑150.png',
                          images: [
                            'assets/images/F150In.png',
                            'assets/images/F150Back.png',
                            'assets/images/F150Side.png',
                          ],
                          brand: 'assets/images/ford.png',
                          name: 'Ford',
                          background: 'assets/images/fordback.png',
                          car: 'Ford',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Ford Explorer') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Ford Explorer\n'
                              'available: Yes\n'
                              'price per day: 1200 ₪ perday\n'
                              'colors: Blue, Black, White\n'
                              'fuel capacity: 70L\n'
                              'top speed: 200 km/h',
                          carimage: 'assets/images/Explorer.png',
                          images: [
                            'assets/images/ExplorerIn.png',
                            'assets/images/ExplorerBack.png',
                            'assets/images/ExplorerSide.png',
                          ],
                          brand: 'assets/images/ford.png',
                          name: 'Ford',
                          background: 'assets/images/fordback.png',
                          car: 'Ford',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Ford Escape') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Ford Escape\n'
                              'available: Yes\n'
                              'price per day: 900 ₪ perday\n'
                              'colors: Red, Black, White\n'
                              'fuel capacity: 55L\n'
                              'top speed: 190 km/h',
                          carimage: 'assets/images/Escape.png',
                          images: [
                            'assets/images/EscapeIn.png',
                            'assets/images/EscapeBack.png',
                            'assets/images/EscapeSide.png',
                          ],
                          brand: 'assets/images/ford.png',
                          name: 'Ford',
                          background: 'assets/images/fordback.png',
                          car: 'Ford',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Ford Ranger') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Ford Ranger\n'
                              'available: Yes\n'
                              'price per day: 1100 ₪ perday\n'
                              'colors: Grey, Black, White\n'
                              'fuel capacity: 80L\n'
                              'top speed: 185 km/h',
                          carimage: 'assets/images/Ranger.png',
                          images: [
                            'assets/images/RangerIn.png',
                            'assets/images/RangerBack.png',
                            'assets/images/RangerSide.png',
                          ],
                          brand: 'assets/images/ford.png',
                          name: 'Ford',
                          background: 'assets/images/fordback.png',
                          car: 'Ford',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Ford Bronco') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Ford Bronco\n'
                              'available: Yes\n'
                              'price per day: 1250 ₪ perday\n'
                              'colors: Green, Black, White\n'
                              'fuel capacity: 71L\n'
                              'top speed: 190 km/h',
                          carimage: 'assets/images/Bronco.png',
                          images: [
                            'assets/images/BroncoIn.png',
                            'assets/images/BroncoBack.png',
                            'assets/images/BroncoSide.png',
                          ],
                          brand: 'assets/images/ford.png',
                          name: 'Ford',
                          background: 'assets/images/fordback.png',
                          car: 'Ford',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Ford Fusion') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Ford Fusion\n'
                              'available: Yes\n'
                              'price per day: 850 ₪ perday\n'
                              'colors: Blue, Black, White\n'
                              'fuel capacity: 61L\n'
                              'top speed: 210 km/h',
                          carimage: 'assets/images/Fusion.png',
                          images: [
                            'assets/images/FusionIn.png',
                            'assets/images/FusionBack.png',
                            'assets/images/FusionSide.png',
                          ],
                          brand: 'assets/images/ford.png',
                          name: 'Ford',
                          background: 'assets/images/fordback.png',
                          car: 'Ford',
                          status: status,
                        ),
                      ),
                    );
                  }
                },
                child: Container(
                  height: 220,
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.asset(car['image']!, fit: BoxFit.cover),
                        ),
                      ),
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.5),
                              ],
                            ),
                          ),
                        ),
                      ),
                      // Text info
                      Positioned(
                        bottom: 12,
                        left: 12,
                        right: 12,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              car['name']!,
                              style: const TextStyle(
                                fontSize: 22,
                                fontFamily: 'Times New Roman',
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                shadows: [
                                  Shadow(
                                    color: Colors.black87,
                                    offset: Offset(1, 1),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              car['description']!,
                              style: const TextStyle(
                                fontSize: 16,
                                fontFamily: 'Times New Roman',
                                fontStyle: FontStyle.italic,
                                color: Colors.white70,
                                shadows: [
                                  Shadow(
                                    color: Colors.black54,
                                    offset: Offset(1, 1),
                                    blurRadius: 3,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 2),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class Skoda extends StatelessWidget {
  final String status;
  const Skoda({super.key, required this.status});
  final List<Map<String, String>> cars = const [
    {
      'image': 'assets/images/Octavia.png',
      'name': 'Skoda Octavia',
      'description': 'Compact sedan/hatch with strong value',
    },
    {
      'image': 'assets/images/Fabia.png',
      'name': 'Skoda Fabia',
      'description': 'Small hatchback with practical use',
    },
    {
      'image': 'assets/images/Superb.png',
      'name': 'Skoda Superb',
      'description': 'Large sedan with space and comfort',
    },
    {
      'image': 'assets/images/Kodiaq.png',
      'name': 'Skoda Kodiaq',
      'description': 'Mid-size SUV with family focus',
    },
    {
      'image': 'assets/images/Scala.png',
      'name': 'Skoda Scala',
      'description': 'Hatchback with good tech and ride',
    },
    {
      'image': 'assets/images/Kamiq.png',
      'name': 'Skoda Kamiq',
      'description': 'City SUV with efficient design',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () {
            if (status == 'Register') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Register()),
              );
              return;
            } else if (status == 'Customer') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const CustomerSign()),
              );
            } else if (status == 'Employee') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Employeesignin()),
              );
            } else {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const ManagerSign()),
              );
            }
          },
        ),

        backgroundColor: Colors.black,
        title: Row(
          children: [
            Image.asset('assets/images/skoda.png', height: 60, width: 60),
            const SizedBox(width: 10),
            const Text(
              'Skoda',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/Skodaback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: cars.length,
            itemBuilder: (context, index) {
              final car = cars[index];
              return InkWell(
                onTap: () {
                  String model = car['name']!;
                  if (model == 'Skoda Octavia') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Skoda Octavia\n'
                              'available: Yes\n'
                              'price per day: 850 ₪ perday\n'
                              'colors: White, Black, Silver\n'
                              'fuel capacity: 55L\n'
                              'top speed: 200 km/h',
                          carimage: 'assets/images/Octavia.png',
                          images: [
                            'assets/images/OctaviaIn.png',
                            'assets/images/OctaviaBack.png',
                            'assets/images/OctaviaSide.png',
                          ],
                          brand: 'assets/images/skoda.png',
                          name: 'Skoda',
                          background: 'assets/images/Skodaback.png',
                          car: 'Skoda',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Skoda Fabia') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Skoda Fabia\n'
                              'available: Yes\n'
                              'price per day: 700 ₪ perday\n'
                              'colors: Red, Black, White\n'
                              'fuel capacity: 45L\n'
                              'top speed: 180 km/h',
                          carimage: 'assets/images/Fabia.png',
                          images: [
                            'assets/images/FabiaIn.png',
                            'assets/images/FabiaBack.png',
                            'assets/images/FabiaSide.png',
                          ],
                          brand: 'assets/images/skoda.png',
                          name: 'Skoda',
                          background: 'assets/images/Skodaback.png',
                          car: 'Skoda',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Skoda Superb') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Skoda Superb\n'
                              'available: Yes\n'
                              'price per day: 950 ₪ perday\n'
                              'colors: Blue, Black, White\n'
                              'fuel capacity: 66L\n'
                              'top speed: 210 km/h',
                          carimage: 'assets/images/Superb.png',
                          images: [
                            'assets/images/SuperbIn.png',
                            'assets/images/SuperbBack.png',
                            'assets/images/SuperbSide.png',
                          ],
                          brand: 'assets/images/skoda.png',
                          name: 'Skoda',
                          background: 'assets/images/Skodaback.png',
                          car: 'Skoda',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Skoda Kodiaq') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Skoda Kodiaq\n'
                              'available: Yes\n'
                              'price per day: 1100 ₪ perday\n'
                              'colors: Grey, Black, White\n'
                              'fuel capacity: 71L\n'
                              'top speed: 195 km/h',
                          carimage: 'assets/images/Kodiaq.png',
                          images: [
                            'assets/images/KodiaqIn.png',
                            'assets/images/KodiaqBack.png',
                            'assets/images/KodiaqSide.png',
                          ],
                          brand: 'assets/images/skoda.png',
                          name: 'Skoda',
                          background: 'assets/images/Skodaback.png',
                          car: 'Skoda',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Skoda Scala') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Skoda Scala\n'
                              'available: Yes\n'
                              'price per day: 800 ₪ perday\n'
                              'colors: Blue, Black, White\n'
                              'fuel capacity: 50L\n'
                              'top speed: 185 km/h',
                          carimage: 'assets/images/Scala.png',
                          images: [
                            'assets/images/ScalaIn.png',
                            'assets/images/ScalaBack.png',
                            'assets/images/ScalaSide.png',
                          ],
                          brand: 'assets/images/skoda.png',
                          name: 'Skoda',
                          background: 'assets/images/Skodaback.png',
                          car: 'Skoda',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Skoda Kamiq') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Skoda Kamiq\n'
                              'available: Yes\n'
                              'price per day: 900 ₪ perday\n'
                              'colors: Red, Black, White\n'
                              'fuel capacity: 50L\n'
                              'top speed: 190 km/h',
                          carimage: 'assets/images/Kamiq.png',
                          images: [
                            'assets/images/KamiqIn.png',
                            'assets/images/KamiqBack.png',
                            'assets/images/KamiqSide.png',
                          ],
                          brand: 'assets/images/skoda.png',
                          name: 'Skoda',
                          background: 'assets/images/Skodaback.png',
                          car: 'Skoda',
                          status: status,
                        ),
                      ),
                    );
                  }
                },
                child: Container(
                  height: 220,
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.asset(car['image']!, fit: BoxFit.cover),
                        ),
                      ),
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.5),
                              ],
                            ),
                          ),
                        ),
                      ),
                      // Text info
                      Positioned(
                        bottom: 12,
                        left: 12,
                        right: 12,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              car['name']!,
                              style: const TextStyle(
                                fontSize: 22,
                                fontFamily: 'Times New Roman',
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                shadows: [
                                  Shadow(
                                    color: Colors.black87,
                                    offset: Offset(1, 1),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              car['description']!,
                              style: const TextStyle(
                                fontSize: 16,
                                fontFamily: 'Times New Roman',
                                fontStyle: FontStyle.italic,
                                color: Colors.white70,
                                shadows: [
                                  Shadow(
                                    color: Colors.black54,
                                    offset: Offset(1, 1),
                                    blurRadius: 3,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 2),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class Tesla extends StatelessWidget {
  final String status;
  const Tesla({super.key, required this.status});
  final List<Map<String, String>> cars = const [
    {
      'image': 'assets/images/TModel S.png',
      'name': 'Tesla Model S',
      'description': 'Long-range luxury electric sedan',
    },
    {
      'image': 'assets/images/Model 3.png',
      'name': 'Tesla Model 3',
      'description': 'Compact electric sedan with high sales',
    },
    {
      'image': 'assets/images/Cybertruck.png',
      'name': 'Tesla Cybertruck',
      'description': 'Futuristic electric pickup',
    },
    {
      'image': 'assets/images/Roadster.png',
      'name': 'Tesla Roadster',
      'description': 'High-performance electric sports car',
    },
    {
      'image': 'assets/images/Model X.png',
      'name': 'Tesla Model X',
      'description': 'Electric SUV with falcon wing doors',
    },
    {
      'image': 'assets/images/Model Y.png',
      'name': 'Tesla Model Y',
      'description': 'Compact electric SUV with wide appeal',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () {
            if (status == 'Register') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Register()),
              );
              return;
            } else if (status == 'Customer') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const CustomerSign()),
              );
            } else if (status == 'Employee') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Employeesignin()),
              );
            } else {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const ManagerSign()),
              );
            }
          },
        ),

        backgroundColor: Colors.black,
        title: Row(
          children: [
            Image.asset('assets/images/tesla.png', height: 60, width: 60),
            const SizedBox(width: 10),
            const Text(
              'Tesla',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/teslaback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: cars.length,
            itemBuilder: (context, index) {
              final car = cars[index];
              return InkWell(
                onTap: () {
                  String model = car['name']!;
                  if (model == 'Tesla Model S') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Tesla Model S\n'
                              'available: Yes\n'
                              'price per day: 2000 ₪ perday\n'
                              'colors: Red, Black, White\n'
                              'fuel capacity: Electric\n'
                              'top speed: 250 km/h',
                          carimage: 'assets/images/TModel S.png',
                          images: [
                            'assets/images/ModelSIn.png',
                            'assets/images/ModelSBack.png',
                            'assets/images/ModelSSide.png',
                          ],
                          brand: 'assets/images/tesla.png',
                          name: 'Tesla',
                          background: 'assets/images/teslaback.png',
                          car: 'Tesla',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Tesla Model 3') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Tesla Model 3\n'
                              'available: Yes\n'
                              'price per day: 1800 ₪ perday\n'
                              'colors: Blue, Black, White\n'
                              'fuel capacity: Electric\n'
                              'top speed: 240 km/h',
                          carimage: 'assets/images/Model 3.png',
                          images: [
                            'assets/images/Model3In.png',
                            'assets/images/Model3Back.png',
                            'assets/images/Model3Side.png',
                          ],
                          brand: 'assets/images/tesla.png',
                          name: 'Tesla',
                          background: 'assets/images/teslaback.png',
                          car: 'Tesla',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Tesla Cybertruck') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Tesla Cybertruck\n'
                              'available: Yes\n'
                              'price per day: 2200 ₪ perday\n'
                              'colors: Silver, Black\n'
                              'fuel capacity: Electric\n'
                              'top speed: 230 km/h',
                          carimage: 'assets/images/Cybertruck.png',
                          images: [
                            'assets/images/CybertruckIn.png',
                            'assets/images/CybertruckBack.png',
                            'assets/images/CybertruckSide.png',
                          ],
                          brand: 'assets/images/tesla.png',
                          name: 'Tesla',
                          background: 'assets/images/teslaback.png',
                          car: 'Tesla',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Tesla Roadster') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Tesla Roadster\n'
                              'available: Yes\n'
                              'price per day: 2500 ₪ perday\n'
                              'colors: Red, Black, White\n'
                              'fuel capacity: Electric\n'
                              'top speed: 400 km/h',
                          carimage: 'assets/images/Roadster.png',
                          images: [
                            'assets/images/RoadsterIn.png',
                            'assets/images/RoadsterBack.png',
                            'assets/images/RoadsterSide.png',
                          ],
                          brand: 'assets/images/tesla.png',
                          name: 'Tesla',
                          background: 'assets/images/teslaback.png',
                          car: 'Tesla',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Tesla Model X') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Tesla Model X\n'
                              'available: Yes\n'
                              'price per day: 2100 ₪ perday\n'
                              'colors: White, Black, Silver\n'
                              'fuel capacity: Electric\n'
                              'top speed: 240 km/h',
                          carimage: 'assets/images/Model X.png',
                          images: [
                            'assets/images/ModelXIn.png',
                            'assets/images/ModelXBack.png',
                            'assets/images/ModelXSide.png',
                          ],
                          brand: 'assets/images/tesla.png',
                          name: 'Tesla',
                          background: 'assets/images/teslaback.png',
                          car: 'Tesla',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Tesla Model Y') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Tesla Model Y\n'
                              'available: Yes\n'
                              'price per day: 1900 ₪ perday\n'
                              'colors: Blue, Black, White\n'
                              'fuel capacity: Electric\n'
                              'top speed: 230 km/h',
                          carimage: 'assets/images/Model Y.png',
                          images: [
                            'assets/images/ModelYIn.png',
                            'assets/images/ModelYBack.png',
                            'assets/images/ModelYSide.png',
                          ],
                          brand: 'assets/images/tesla.png',
                          name: 'Tesla',
                          background: 'assets/images/teslaback.png',
                          car: 'Tesla',
                          status: status,
                        ),
                      ),
                    );
                  }
                },
                child: Container(
                  height: 220,
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.asset(car['image']!, fit: BoxFit.cover),
                        ),
                      ),
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.5),
                              ],
                            ),
                          ),
                        ),
                      ),
                      // Text info
                      Positioned(
                        bottom: 12,
                        left: 12,
                        right: 12,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              car['name']!,
                              style: const TextStyle(
                                fontSize: 22,
                                fontFamily: 'Times New Roman',
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                shadows: [
                                  Shadow(
                                    color: Colors.black87,
                                    offset: Offset(1, 1),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              car['description']!,
                              style: const TextStyle(
                                fontSize: 16,
                                fontFamily: 'Times New Roman',
                                fontStyle: FontStyle.italic,
                                color: Colors.white70,
                                shadows: [
                                  Shadow(
                                    color: Colors.black54,
                                    offset: Offset(1, 1),
                                    blurRadius: 3,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 2),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class Nissan extends StatelessWidget {
  final String status;
  const Nissan({super.key, required this.status});
  final List<Map<String, String>> cars = const [
    {
      'image': 'assets/images/altima.png',
      'name': 'Tesla Model S',
      'description': 'Long-range luxury electric sedan',
    },
    {
      'image': 'assets/images/Sentra.png',
      'name': 'Tesla Model 3',
      'description': 'Compact electric sedan with high sales',
    },
    {
      'image': 'assets/images/Maxima.png',
      'name': 'Tesla Cybertruck',
      'description': 'Futuristic electric pickup',
    },
    {
      'image': 'assets/images/Rogue.png',
      'name': 'Tesla Roadster',
      'description': 'High-performance electric sports car',
    },
    {
      'image': 'assets/images/Murano.png',
      'name': 'Tesla Model X',
      'description': 'Electric SUV with falcon wing doors',
    },
    {
      'image': 'assets/images/Pathfinder.png',
      'name': 'Tesla Model Y',
      'description': 'Compact electric SUV with wide appeal',
    },
    {
      'image': 'assets/images/Frontier.png',
      'name': 'Tesla Model Y',
      'description': 'Compact electric SUV with wide appeal',
    },
    {
      'image': 'assets/images/Titan.png',
      'name': 'Tesla Model Y',
      'description': 'Compact electric SUV with wide appeal',
    },
    {
      'image': 'assets/images/GT‑R.png',
      'name': 'Tesla Model Y',
      'description': 'Compact electric SUV with wide appeal',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () {
            if (status == 'Register') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Register()),
              );
              return;
            } else if (status == 'Customer') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const CustomerSign()),
              );
            } else if (status == 'Employee') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Employeesignin()),
              );
            } else {
                Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const ManagerSign()),
              );
            }
          },
        ),

        backgroundColor: Colors.black,
        title: Row(
          children: [
            Image.asset('assets/images/nissan.png', height: 60, width: 60),
            const SizedBox(width: 10),
            const Text(
              'Nissan',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/Nissanback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: cars.length,
            itemBuilder: (context, index) {
              final car = cars[index];
              return InkWell(
                onTap: () {
                  String model = car['name']!;
                  if (model == 'Nissan Altima') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Nissan Altima\n'
                              'available: Yes\n'
                              'price per day: 900 ₪ perday\n'
                              'colors: White, Black, Silver\n'
                              'fuel capacity: 50L\n'
                              'top speed: 210 km/h',
                          carimage: 'assets/images/altima.png',
                          images: [
                            'assets/images/AltimaIn.png',
                            'assets/images/AltimaBack.png',
                            'assets/images/AltimaSide.png',
                          ],
                          brand: 'assets/images/nissan.png',
                          name: 'Nissan',
                          background: 'assets/images/Nissanback.png',
                          car: 'Nissan',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Nissan Sentra') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Nissan Sentra\n'
                              'available: Yes\n'
                              'price per day: 800 ₪ perday\n'
                              'colors: Red, Black, White\n'
                              'fuel capacity: 45L\n'
                              'top speed: 190 km/h',
                          carimage: 'assets/images/Sentra.png',
                          images: [
                            'assets/images/SentraIn.png',
                            'assets/images/SentraBack.png',
                            'assets/images/SentraSide.png',
                          ],
                          brand: 'assets/images/nissan.png',
                          name: 'Nissan',
                          background: 'assets/images/Nissanback.png',
                          car: 'Nissan',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Nissan Maxima') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Nissan Maxima\n'
                              'available: Yes\n'
                              'price per day: 1000 ₪ perday\n'
                              'colors: Blue, Black, White\n'
                              'fuel capacity: 60L\n'
                              'top speed: 220 km/h',
                          carimage: 'assets/images/Maxima.png',
                          images: [
                            'assets/images/MaximaIn.png',
                            'assets/images/MaximaBack.png',
                            'assets/images/MaximaSide.png',
                          ],
                          brand: 'assets/images/nissan.png',
                          name: 'Nissan',
                          background: 'assets/images/Nissanback.png',
                          car: 'Nissan',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Nissan Rogue') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Nissan Rogue\n'
                              'available: Yes\n'
                              'price per day: 1100 ₪ perday\n'
                              'colors: Grey, Black, White\n'
                              'fuel capacity: 65L\n'
                              'top speed: 200 km/h',
                          carimage: 'assets/images/Rogue.png',
                          images: [
                            'assets/images/RogueIn.png',
                            'assets/images/RogueBack.png',
                            'assets/images/RogueSide.png',
                          ],
                          brand: 'assets/images/nissan.png',
                          name: 'Nissan',
                          background: 'assets/images/Nissanback.png',
                          car: 'Nissan',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Nissan Murano') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Nissan Murano\n'
                              'available: Yes\n'
                              'price per day: 1200 ₪ perday\n'
                              'colors: Red, Black, White\n'
                              'fuel capacity: 70L\n'
                              'top speed: 195 km/h',
                          carimage: 'assets/images/Murano.png',
                          images: [
                            'assets/images/MuranoIn.png',
                            'assets/images/MuranoBack.png',
                            'assets/images/MuranoSide.png',
                          ],
                          brand: 'assets/images/nissan.png',
                          name: 'Nissan',
                          background: 'assets/images/Nissanback.png',
                          car: 'Nissan',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Nissan Pathfinder') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Nissan Pathfinder\n'
                              'available: Yes\n'
                              'price per day: 1300 ₪ perday\n'
                              'colors: Blue, Black, White\n'
                              'fuel capacity: 75L\n'
                              'top speed: 190 km/h',
                          carimage: 'assets/images/Pathfinder.png',
                          images: [
                            'assets/images/PathfinderIn.png',
                            'assets/images/PathfinderBack.png',
                            'assets/images/PathfinderSide.png',
                          ],
                          brand: 'assets/images/nissan.png',
                          name: 'Nissan',
                          background: 'assets/images/Nissanback.png',
                          car: 'Nissan',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Nissan Frontier') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Nissan Frontier\n'
                              'available: Yes\n'
                              'price per day: 1400 ₪ perday\n'
                              'colors: Grey, Black, White\n'
                              'fuel capacity: 80L\n'
                              'top speed: 185 km/h',
                          carimage: 'assets/images/Frontier.png',
                          images: [
                            'assets/images/FrontierIn.png',
                            'assets/images/FrontierBack.png',
                            'assets/images/FrontierSide.png',
                          ],
                          brand: 'assets/images/nissan.png',
                          name: 'Nissan',
                          background: 'assets/images/Nissanback.png',
                          car: 'Nissan',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Nissan Titan') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Nissan Titan\n'
                              'available: Yes\n'
                              'price per day: 1500 ₪ perday\n'
                              'colors: Red, Black, White\n'
                              'fuel capacity: 85L\n'
                              'top speed: 180 km/h',
                          carimage: 'assets/images/Titan.png',
                          images: [
                            'assets/images/TitanIn.png',
                            'assets/images/TitanBack.png',
                            'assets/images/TitanSide.png',
                          ],
                          brand: 'assets/images/nissan.png',
                          name: 'Nissan',
                          background: 'assets/images/Nissanback.png',
                          car: 'Nissan',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Nissan GT‑R') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Nissan GT‑R\n'
                              'available: Yes\n'
                              'price per day: 3000 ₪ perday\n'
                              'colors: Black, White, Silver\n'
                              'fuel capacity: 74L\n'
                              'top speed: 315 km/h',
                          carimage: 'assets/images/GT‑R.png',
                          images: [
                            'assets/images/GTRIn.png',
                            'assets/images/GTRBack.png',
                            'assets/images/GTRSide.png',
                          ],
                          brand: 'assets/images/nissan.png',
                          name: 'Nissan',
                          background: 'assets/images/Nissanback.png',
                          car: 'Nissan',
                          status: status,
                        ),
                      ),
                    );
                  }
                },
                child: Container(
                  height: 220,
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.asset(car['image']!, fit: BoxFit.cover),
                        ),
                      ),
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.5),
                              ],
                            ),
                          ),
                        ),
                      ),
                      // Text info
                      Positioned(
                        bottom: 12,
                        left: 12,
                        right: 12,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              car['name']!,
                              style: const TextStyle(
                                fontSize: 22,
                                fontFamily: 'Times New Roman',
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                shadows: [
                                  Shadow(
                                    color: Colors.black87,
                                    offset: Offset(1, 1),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              car['description']!,
                              style: const TextStyle(
                                fontSize: 16,
                                fontFamily: 'Times New Roman',
                                fontStyle: FontStyle.italic,
                                color: Colors.white70,
                                shadows: [
                                  Shadow(
                                    color: Colors.black54,
                                    offset: Offset(1, 1),
                                    blurRadius: 3,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 2),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class Volkswagen extends StatelessWidget {
  final String status;
  const Volkswagen({super.key, required this.status});
  final List<Map<String, String>> cars = const [
    {
      'image': 'assets/images/Jetta.png',
      'name': 'Volkswagen Jetta',
      'description': 'Compact sedan with efficiency and value',
    },
    {
      'image': 'assets/images/Passat.png',
      'name': 'Volkswagen Passat',
      'description': 'Mid-size sedan with comfort',
    },
    {
      'image': 'assets/images/Tiguan.png',
      'name': 'Volkswagen Tiguan',
      'description': 'Compact SUV with versatility',
    },
    {
      'image': 'assets/images/Atlas.png',
      'name': 'Volkswagen Atlas',
      'description': 'Large SUV with family space',
    },
    {
      'image': 'assets/images/Beetle.png',
      'name': 'Volkswagen Beetle',
      'description': 'Iconic compact with classic design',
    },
    {
      'image': 'assets/images/Polo.png',
      'name': 'Volkswagen Polo',
      'description': 'Small city hatchback with fuel efficiency',
    },
    {
      'image': 'assets/images/Arteon.png',
      'name': 'Volkswagen Arteon',
      'description': 'Stylish liftback with performance focus',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
           onPressed: () {
            if (status == 'Register') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Register()),
              );
              return;
            } else if (status == 'Customer') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const CustomerSign()),
              );
            } else if (status == 'Employee') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Employeesignin()),
              );
            } else {
                Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const ManagerSign()),
              );
            }
          },
        ),

        backgroundColor: Colors.black,
        title: Row(
          children: [
            Image.asset('assets/images/volkswagen.png', height: 60, width: 60),
            const SizedBox(width: 10),
            const Text(
              'Volkswagen',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/Volkswagenback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: cars.length,
            itemBuilder: (context, index) {
              final car = cars[index];
              return InkWell(
                onTap: () {
                  String model = car['name']!;
                  if (model == 'Volkswagen Jetta') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Volkswagen Jetta\n'
                              'available: Yes\n'
                              'price per day: 800 ₪ perday\n'
                              'colors: Red, Black, White\n'
                              'fuel capacity: 45L\n'
                              'top speed: 200 km/h',
                          carimage: 'assets/images/Jetta.png',
                          images: [
                            'assets/images/JettaIn.png',
                            'assets/images/JettaBack.png',
                            'assets/images/JettaSide.png',
                          ],
                          brand: 'assets/images/volkswagen.png',
                          name: 'Volkswagen',
                          background: 'assets/images/Volkswagenback.png',
                          car: 'Volkswagen',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Volkswagen Passat') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Volkswagen Passat\n'
                              'available: Yes\n'
                              'price per day: 950 ₪ perday\n'
                              'colors: Blue, Black, White\n'
                              'fuel capacity: 60L\n'
                              'top speed: 220 km/h',
                          carimage: 'assets/images/Passat.png',
                          images: [
                            'assets/images/PassatIn.png',
                            'assets/images/PassatBack.png',
                            'assets/images/PassatSide.png',
                          ],
                          brand: 'assets/images/volkswagen.png',
                          name: 'Volkswagen',
                          background: 'assets/images/Volkswagenback.png',
                          car: 'Volkswagen',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Volkswagen Tiguan') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Volkswagen Tiguan\n'
                              'available: Yes\n'
                              'price per day: 1100 ₪ perday\n'
                              'colors: Grey, Black, White\n'
                              'fuel capacity: 65L\n'
                              'top speed: 200 km/h',
                          carimage: 'assets/images/Tiguan.png',
                          images: [
                            'assets/images/TiguanIn.png',
                            'assets/images/TiguanBack.png',
                            'assets/images/TiguanSide.png',
                          ],
                          brand: 'assets/images/volkswagen.png',
                          name: 'Volkswagen',
                          background: 'assets/images/Volkswagenback.png',
                          car: 'Volkswagen',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Volkswagen Atlas') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Volkswagen Atlas\n'
                              'available: Yes\n'
                              'price per day: 1300 ₪ perday\n'
                              'colors: Red, Black, White\n'
                              'fuel capacity: 75L\n'
                              'top speed: 190 km/h',
                          carimage: 'assets/images/Atlas.png',
                          images: [
                            'assets/images/AtlasIn.png',
                            'assets/images/AtlasBack.png',
                            'assets/images/AtlasSide.png',
                          ],
                          brand: 'assets/images/volkswagen.png',
                          name: 'Volkswagen',
                          background: 'assets/images/Volkswagenback.png',
                          car: 'Volkswagen',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Volkswagen Beetle') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Volkswagen Beetle\n'
                              'available: Yes\n'
                              'price per day: 900 ₪ perday\n'
                              'colors: Yellow, Black, White\n'
                              'fuel capacity: 45L\n'
                              'top speed: 180 km/h',
                          carimage: 'assets/images/Beetle.png',
                          images: [
                            'assets/images/BeetleIn.png',
                            'assets/images/BeetleBack.png',
                            'assets/images/BeetleSide.png',
                          ],
                          brand: 'assets/images/volkswagen.png',
                          name: 'Volkswagen',
                          background: 'assets/images/Volkswagenback.png',
                          car: 'Volkswagen',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Volkswagen Polo') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Volkswagen Polo\n'
                              'available: Yes\n'
                              'price per day: 750 ₪ perday\n'
                              'colors: White, Black, Silver\n'
                              'fuel capacity: 40L\n'
                              'top speed: 170 km/h',
                          carimage: 'assets/images/Polo.png',
                          images: [
                            'assets/images/PoloIn.png',
                            'assets/images/PoloBack.png',
                            'assets/images/PoloSide.png',
                          ],
                          brand: 'assets/images/volkswagen.png',
                          name: 'Volkswagen',
                          background: 'assets/images/Volkswagenback.png',
                          car: 'Volkswagen',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Volkswagen Arteon') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Volkswagen Arteon\n'
                              'available: Yes\n'
                              'price per day: 1200 ₪ perday\n'
                              'colors: Blue, Black, White\n'
                              'fuel capacity: 60L\n'
                              'top speed: 240 km/h',
                          carimage: 'assets/images/Arteon.png',
                          images: [
                            'assets/images/ArteonIn.png',
                            'assets/images/ArteonBack.png',
                            'assets/images/ArteonSide.png',
                          ],
                          brand: 'assets/images/volkswagen.png',
                          name: 'Volkswagen',
                          background: 'assets/images/Volkswagenback.png',
                          car: 'Volkswagen',
                          status: status,
                        ),
                      ),
                    );
                  }
                },

                child: Container(
                  height: 220,
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.asset(car['image']!, fit: BoxFit.cover),
                        ),
                      ),
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.5),
                              ],
                            ),
                          ),
                        ),
                      ),
                      // Text info
                      Positioned(
                        bottom: 12,
                        left: 12,
                        right: 12,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              car['name']!,
                              style: const TextStyle(
                                fontSize: 22,
                                fontFamily: 'Times New Roman',
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                shadows: [
                                  Shadow(
                                    color: Colors.black87,
                                    offset: Offset(1, 1),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              car['description']!,
                              style: const TextStyle(
                                fontSize: 16,
                                fontFamily: 'Times New Roman',
                                fontStyle: FontStyle.italic,
                                color: Colors.white70,
                                shadows: [
                                  Shadow(
                                    color: Colors.black54,
                                    offset: Offset(1, 1),
                                    blurRadius: 3,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 2),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class Subaru extends StatelessWidget {
  final String status;
  const Subaru({super.key, required this.status});
  final List<Map<String, String>> cars = const [
    {
      'image': 'assets/images/Outback.png',
      'name': 'Subaru Outback',
      'description': 'Rugged wagon with off-road ability',
    },
    {
      'image': 'assets/images/Forester.png',
      'name': 'Subaru Forester',
      'description': 'Compact SUV with strong visibility',
    },
    {
      'image': 'assets/images/Crosstrek.png',
      'name': 'Subaru Crosstrek',
      'description': 'Small SUV with capability and efficiency',
    },
    {
      'image': 'assets/images/Legacy.png',
      'name': 'Subaru Legacy',
      'description': 'Mid-size sedan with all-wheel drive',
    },
    {
      'image': 'assets/images/BRZ.png',
      'name': 'Subaru BRZ',
      'description': 'Sport coupe with rear-wheel drive',
    },
    {
      'image': 'assets/images/WRX.png',
      'name': 'Subaru WRX',
      'description': 'Sporty sedan with rally heritage',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () {
            if (status == 'Register') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Register()),
              );
              return;
            } else if (status == 'Customer') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const CustomerSign()),
              );
            } else if (status == 'Employee') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Employeesignin()),
              );
            } else {
                Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const ManagerSign()),
              );
            }
          },
        ),

        backgroundColor: Colors.black,
        title: Row(
          children: [
            Image.asset('assets/images/subaru.png', height: 60, width: 60),
            const SizedBox(width: 10),
            const Text(
              'Subaru',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/Subaruback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: cars.length,
            itemBuilder: (context, index) {
              final car = cars[index];
              return InkWell(
                onTap: () {
                  String model = car['name']!;
                  if (model == 'Subaru Outback') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Subaru Outback\n'
                              'available: Yes\n'
                              'price per day: 900 ₪ perday\n'
                              'colors: Green, Black, White\n'
                              'fuel capacity: 70L\n'
                              'top speed: 180 km/h',
                          carimage: 'assets/images/Outback.png',
                          images: [
                            'assets/images/OutbackIn.png',
                            'assets/images/OutbackBack.png',
                            'assets/images/OutbackSide.png',
                          ],
                          brand: 'assets/images/subaru.png',
                          name: 'Subaru',
                          background: 'assets/images/Subaruback.png',
                          car: 'Subaru',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Subaru Forester') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Subaru Forester\n'
                              'available: Yes\n'
                              'price per day: 1000 ₪ perday\n'
                              'colors: Blue, Black, White\n'
                              'fuel capacity: 65L\n'
                              'top speed: 190 km/h',
                          carimage: 'assets/images/Forester.png',
                          images: [
                            'assets/images/ForesterIn.png',
                            'assets/images/ForesterBack.png',
                            'assets/images/ForesterSide.png',
                          ],
                          brand: 'assets/images/subaru.png',
                          name: 'Subaru',
                          background: 'assets/images/Subaruback.png',
                          car: 'Subaru',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Subaru Crosstrek') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Subaru Crosstrek\n'
                              'available: Yes\n'
                              'price per day: 950 ₪ perday\n'
                              'colors: Orange, Black, White\n'
                              'fuel capacity: 60L\n'
                              'top speed: 185 km/h',
                          carimage: 'assets/images/Crosstrek.png',
                          images: [
                            'assets/images/CrosstrekIn.png',
                            'assets/images/CrosstrekBack.png',
                            'assets/images/CrosstrekSide.png',
                          ],
                          brand: 'assets/images/subaru.png',
                          name: 'Subaru',
                          background: 'assets/images/Subaruback.png',
                          car: 'Subaru',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Subaru Legacy') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Subaru Legacy\n'
                              'available: Yes\n'
                              'price per day: 1100 ₪ perday\n'
                              'colors: Silver, Black, White\n'
                              'fuel capacity: 65L\n'
                              'top speed: 200 km/h',
                          carimage: 'assets/images/Legacy.png',
                          images: [
                            'assets/images/LegacyIn.png',
                            'assets/images/LegacyBack.png',
                            'assets/images/LegacySide.png',
                          ],
                          brand: 'assets/images/subaru.png',
                          name: 'Subaru',
                          background: 'assets/images/Subaruback.png',
                          car: 'Subaru',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Subaru BRZ') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Subaru BRZ\n'
                              'available: Yes\n'
                              'price per day: 1500 ₪ perday\n'
                              'colors: Red, Black, White\n'
                              'fuel capacity: 50L\n'
                              'top speed: 230 km/h',
                          carimage: 'assets/images/BRZ.png',
                          images: [
                            'assets/images/BRZIn.png',
                            'assets/images/BRZBack.png',
                            'assets/images/BRZSide.png',
                          ],
                          brand: 'assets/images/subaru.png',
                          name: 'Subaru',
                          background: 'assets/images/Subaruback.png',
                          car: 'Subaru',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Subaru WRX') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Subaru WRX\n'
                              'available: Yes\n'
                              'price per day: 1600 ₪ perday\n'
                              'colors: Blue, Black, White\n'
                              'fuel capacity: 55L\n'
                              'top speed: 240 km/h',
                          carimage: 'assets/images/WRX.png',
                          images: [
                            'assets/images/WRXIn.png',
                            'assets/images/WRXBack.png',
                          ],
                          brand: 'assets/images/subaru.png',
                          name: 'Subaru',
                          background: 'assets/images/Subaruback.png',
                          car: 'Subaru',
                          status: status,
                        ),
                      ),
                    );
                  }
                },
                child: Container(
                  height: 220,
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.asset(car['image']!, fit: BoxFit.cover),
                        ),
                      ),
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.5),
                              ],
                            ),
                          ),
                        ),
                      ),
                      // Text info
                      Positioned(
                        bottom: 12,
                        left: 12,
                        right: 12,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              car['name']!,
                              style: const TextStyle(
                                fontSize: 22,
                                fontFamily: 'Times New Roman',
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                shadows: [
                                  Shadow(
                                    color: Colors.black87,
                                    offset: Offset(1, 1),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              car['description']!,
                              style: const TextStyle(
                                fontSize: 16,
                                fontFamily: 'Times New Roman',
                                fontStyle: FontStyle.italic,
                                color: Colors.white70,
                                shadows: [
                                  Shadow(
                                    color: Colors.black54,
                                    offset: Offset(1, 1),
                                    blurRadius: 3,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 2),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class Lexus extends StatelessWidget {
  final String status;
  const Lexus({super.key, required this.status});
  final List<Map<String, String>> cars = const [
    {
      'image': 'assets/images/RX.png',
      'name': 'Lexus RX',
      'description': 'Luxury mid-size SUV with smooth ride',
    },
    {
      'image': 'assets/images/ES.png',
      'name': 'Lexus ES',
      'description': 'Comfort-focused luxury sedan',
    },
    {
      'image': 'assets/images/NX.png',
      'name': 'Lexus NX',
      'description': 'Compact luxury SUV with tech features',
    },
    {
      'image': 'assets/images/LS.png',
      'name': 'Lexus LS',
      'description': 'Flagship full-size luxury sedan',
    },
    {
      'image': 'assets/images/GX.png',
      'name': 'Lexus GX',
      'description': 'Body-on-frame SUV with off-road ability',
    },
    {
      'image': 'assets/images/LX.png',
      'name': 'Lexus LX',
      'description': 'Large luxury SUV with power',
    },
    {
      'image': 'assets/images/RC.png',
      'name': 'Lexus RC',
      'description': 'Luxury sport coupe',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
           onPressed: () {
            if (status == 'Register') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Register()),
              );
              return;
            } else if (status == 'Customer') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const CustomerSign()),
              );
            } else if (status == 'Employee') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Employeesignin()),
              );
            } else {
                Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const ManagerSign()),
              );
            }
          },
        ),

        backgroundColor: Colors.black,
        title: Row(
          children: [
            Image.asset('assets/images/lexus.png', height: 60, width: 60),
            const SizedBox(width: 10),
            const Text(
              'Lexus',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/Lexusback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: cars.length,
            itemBuilder: (context, index) {
              final car = cars[index];
              return InkWell(
                onTap: () {
                  String model = car['name']!;
                  if (model == 'Lexus RX') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Lexus RX\n'
                              'available: Yes\n'
                              'price per day: 1400 ₪ perday\n'
                              'colors: White, Black, Silver\n'
                              'fuel capacity: 65L\n'
                              'top speed: 210 km/h',
                          carimage: 'assets/images/RX.png',
                          images: [
                            'assets/images/RXIn.png',
                            'assets/images/RXBack.png',
                            'assets/images/RXSide.png',
                          ],
                          brand: 'assets/images/lexus.png',
                          name: 'Lexus',
                          background: 'assets/images/Lexusback.png',
                          car: 'Lexus',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Lexus ES') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Lexus ES\n'
                              'available: Yes\n'
                              'price per day: 1300 ₪ perday\n'
                              'colors: Blue, Black, White\n'
                              'fuel capacity: 60L\n'
                              'top speed: 200 km/h',
                          carimage: 'assets/images/ES.png',
                          images: [
                            'assets/images/ESIn.png',
                            'assets/images/ESBack.png',
                            'assets/images/ESSide.png',
                          ],
                          brand: 'assets/images/lexus.png',
                          name: 'Lexus',
                          background: 'assets/images/Lexusback.png',
                          car: 'Lexus',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Lexus NX') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Lexus NX\n'
                              'available: Yes\n'
                              'price per day: 1250 ₪ perday\n'
                              'colors: Grey, Black, White\n'
                              'fuel capacity: 55L\n'
                              'top speed: 190 km/h',
                          carimage: 'assets/images/NX.png',
                          images: [
                            'assets/images/NXIn.png',
                            'assets/images/NXBack.png',
                            'assets/images/NXSide.png',
                          ],
                          brand: 'assets/images/lexus.png',
                          name: 'Lexus',
                          background: 'assets/images/Lexusback.png',
                          car: 'Lexus',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Lexus LS') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Lexus LS\n'
                              'available: Yes\n'
                              'price per day: 2000 ₪ perday\n'
                              'colors: Black, White, Silver\n'
                              'fuel capacity: 70L\n'
                              'top speed: 250 km/h',
                          carimage: 'assets/images/LS.png',
                          images: [
                            'assets/images/LSIn.png',
                            'assets/images/LSBack.png',
                            'assets/images/LSSide.png',
                          ],
                          brand: 'assets/images/lexus.png',
                          name: 'Lexus',
                          background: 'assets/images/Lexusback.png',
                          car: 'Lexus',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Lexus GX') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Lexus GX\n'
                              'available: Yes\n'
                              'price per day: 1500 ₪ perday\n'
                              'colors: Green, Black, White\n'
                              'fuel capacity: 80L\n'
                              'top speed: 210 km/h',
                          carimage: 'assets/images/GX.png',
                          images: [
                            'assets/images/GXIn.png',
                            'assets/images/GXBack.png',
                            'assets/images/GXSide.png',
                          ],
                          brand: 'assets/images/lexus.png',
                          name: 'Lexus',
                          background: 'assets/images/Lexusback.png',
                          car: 'Lexus',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Lexus LX') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Lexus LX\n'
                              'available: Yes\n'
                              'price per day: 1800 ₪ perday\n'
                              'colors: White, Black, Silver\n'
                              'fuel capacity: 90L\n'
                              'top speed: 220 km/h',
                          carimage: 'assets/images/LX.png',
                          images: [
                            'assets/images/LXIn.png',
                            'assets/images/LXBack.png',
                            'assets/images/LXSide.png',
                          ],
                          brand: 'assets/images/lexus.png',
                          name: 'Lexus',
                          background: 'assets/images/Lexusback.png',
                          car: 'Lexus',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Lexus RC') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Lexus RC\n'
                              'available: Yes\n'
                              'price per day: 1600 ₪ perday\n'
                              'colors: Red, Black, White\n'
                              'fuel capacity: 60L\n'
                              'top speed: 240 km/h',
                          carimage: 'assets/images/RC.png',
                          images: [
                            'assets/images/RCIn.png',
                            'assets/images/RCBack.png',
                            'assets/images/RCSide.png',
                          ],
                          brand: 'assets/images/lexus.png',
                          name: 'Lexus',
                          background: 'assets/images/Lexusback.png',
                          car: 'Lexus',
                          status: status,
                        ),
                      ),
                    );
                  }
                },
                child: Container(
                  height: 220,
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.asset(car['image']!, fit: BoxFit.cover),
                        ),
                      ),
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.5),
                              ],
                            ),
                          ),
                        ),
                      ),
                      // Text info
                      Positioned(
                        bottom: 12,
                        left: 12,
                        right: 12,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              car['name']!,
                              style: const TextStyle(
                                fontSize: 22,
                                fontFamily: 'Times New Roman',
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                shadows: [
                                  Shadow(
                                    color: Colors.black87,
                                    offset: Offset(1, 1),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              car['description']!,
                              style: const TextStyle(
                                fontSize: 16,
                                fontFamily: 'Times New Roman',
                                fontStyle: FontStyle.italic,
                                color: Colors.white70,
                                shadows: [
                                  Shadow(
                                    color: Colors.black54,
                                    offset: Offset(1, 1),
                                    blurRadius: 3,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 2),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class Acura extends StatelessWidget {
  final String status;
  const Acura({super.key, required this.status});
  final List<Map<String, String>> cars = const [
    {
      'image': 'assets/images/MDX.png',
      'name': 'Acura MDX',
      'description': 'Luxury mid-size SUV with smooth ride',
    },
    {
      'image': 'assets/images/TLX.png',
      'name': 'Acura TLX',
      'description': 'Comfort-focused luxury sedan',
    },
    {
      'image': 'assets/images/NSX.png',
      'name': 'Acura NSX',
      'description': 'High-performance sports car',
    },
    {
      'image': 'assets/images/ILX.png',
      'name': 'Acura ILX',
      'description': 'Compact luxury sedan with efficiency',
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () {
            if (status == 'Register') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Register()),
              );
              return;
            } else if (status == 'Customer') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const CustomerSign()),
              );
            } else if (status == 'Employee') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Employeesignin()),
              );
            } else {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const ManagerSign()),
              );
            }
          },
        ),

        backgroundColor: Colors.black,
        title: Row(
          children: [
            Image.asset('assets/images/Acura.png', height: 60, width: 60),
            const SizedBox(width: 10),
            const Text(
              'Acura',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/Acuraback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: cars.length,
            itemBuilder: (context, index) {
              final car = cars[index];
              return InkWell(
                onTap: () {
                  String model = car['name']!;
                  if (model == 'Acura MDX') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Acura MDX\n'
                              'available: Yes\n'
                              'price per day: 1450 ₪ perday\n'
                              'colors: White, Black, Silver\n'
                              'fuel capacity: 70L\n'
                              'top speed: 210 km/h',
                          carimage: 'assets/images/MDX.png',
                          images: [
                            'assets/images/MDXIn.png',
                            'assets/images/MDXBack.png',
                            'assets/images/MDXSide.png',
                          ],
                          brand: 'assets/images/Acura.png',
                          name: 'Acura',
                          background: 'assets/images/Acuraback.png',
                          car: 'Acura',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Acura TLX') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Acura TLX\n'
                              'available: Yes\n'
                              'price per day: 1350 ₪ perday\n'
                              'colors: Blue, Black, White\n'
                              'fuel capacity: 60L\n'
                              'top speed: 200 km/h',
                          carimage: 'assets/images/TLX.png',
                          images: [
                            'assets/images/TLXIn.png',
                            'assets/images/TLXBack.png',
                            'assets/images/TLXSide.png',
                          ],
                          brand: 'assets/images/Acura.png',
                          name: 'Acura',
                          background: 'assets/images/Acuraback.png',
                          car: 'Acura',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Acura NSX') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Acura NSX\n'
                              'available: Yes\n'
                              'price per day: 2500 ₪ perday\n'
                              'colors: Red, Black, White\n'
                              'fuel capacity: 55L\n'
                              'top speed: 300 km/h',
                          carimage: 'assets/images/NSX.png',
                          images: [
                            'assets/images/NSXIn.png',
                            'assets/images/NSXBack.png',
                            'assets/images/NSXSide.png',
                          ],
                          brand: 'assets/images/Acura.png',
                          name: 'Acura',
                          background: 'assets/images/Acuraback.png',
                          car: 'Acura',
                          status: status,
                        ),
                      ),
                    );
                  } else if (model == 'Acura ILX') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(
                          description:
                              'name: Acura ILX\n'
                              'available: Yes\n'
                              'price per day: 1200 ₪ perday\n'
                              'colors: Silver, Black, White\n'
                              'fuel capacity: 50L\n'
                              'top speed: 190 km/h',
                          carimage: 'assets/images/ILX.png',
                          images: [
                            'assets/images/ILXIn.png',
                            'assets/images/ILXBack.png',
                            'assets/images/ILXSide.png',
                          ],
                          brand: 'assets/images/Acura.png',
                          name: 'Acura',
                          background: 'assets/images/Acuraback.png',
                          car: 'Acura',
                          status: status,
                        ),
                      ),
                    );
                  }
                },
                child: Container(
                  height: 220,
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.asset(car['image']!, fit: BoxFit.cover),
                        ),
                      ),
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.5),
                              ],
                            ),
                          ),
                        ),
                      ),
                      // Text info
                      Positioned(
                        bottom: 12,
                        left: 12,
                        right: 12,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              car['name']!,
                              style: const TextStyle(
                                fontSize: 22,
                                fontFamily: 'Times New Roman',
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                shadows: [
                                  Shadow(
                                    color: Colors.black87,
                                    offset: Offset(1, 1),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              car['description']!,
                              style: const TextStyle(
                                fontSize: 16,
                                fontFamily: 'Times New Roman',
                                fontStyle: FontStyle.italic,
                                color: Colors.white70,
                                shadows: [
                                  Shadow(
                                    color: Colors.black54,
                                    offset: Offset(1, 1),
                                    blurRadius: 3,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 2),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class Details extends StatelessWidget {
  final String description;
  final String carimage;
  final List<String> images;
  final String brand;
  final String name;
  final String background;
  final String car;
  final String status;

  const Details({
    super.key,
    required this.description,
    required this.carimage,
    required this.images,
    required this.brand,
    required this.name,
    required this.background,
    required this.car,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    final Map<String, Widget> carPages = {
      'Rolls Royce': RollsRoyce(status: this.status),
      'BMW': BMW(status: this.status),
      'Mercedes': Mercedes(status: this.status),
      'Audi': Audi(status: this.status),
      'Toyota': Toyota(status: this.status),
      'Honda': Honda(status: this.status),
      'Nissan': Nissan(status: this.status),
      'Ford': Ford(status: this.status),
      'Chevrolet': Chevrolet(status: this.status),
      'Kia': Kia(status: this.status),
      'Lamborghini': Lamborghini(status: this.status),
      'Ferrari': Ferrari(status: this.status),
      'Porsche': Porsche(status: this.status),
      'Maserati': Maserati(status: this.status),
      'Jaguar': Jaguar(status: this.status),
      'Bentley': Bentley(status: this.status),
      'Bugatti': Bugatti(status: this.status),
      'McLaren': McLaren(status: this.status),
      'Aston Martin': astonmartin(status: this.status),
      'Subaru': Subaru(status: this.status),
      'Lexus': Lexus(status: this.status),
      'Acura': Acura(status: this.status),
      'Tesla': Tesla(status: this.status),
      'Volkswagen': Volkswagen(status: this.status),
      'Range Rover': RangeRover(status: this.status),
      'Jeep': Jeep(status: this.status),
      'Dodge': Dodge(status: this.status),
    };

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 63, 62, 62),
          onPressed: () {
            final page = carPages[car];
            if (page != null) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => page),
              );
            }
          },
        ),
        title: Row(
          children: [
            Image.asset(brand, height: 60, width: 60),
            const SizedBox(width: 10),
            Text(
              name,
              style: const TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 86, 84, 84),
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Positioned.fill(child: Image.asset(background, fit: BoxFit.cover)),
          Padding(
            padding: const EdgeInsets.all(40),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        color: Colors.black.withOpacity(0.2),
                        child: Column(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: Image.asset(
                                carimage,
                                width: 200,
                                height: 240,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              description,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 18,
                                color: Color.fromARGB(255, 172, 166, 166),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  if (images.length >= 3)
                    SizedBox(
                      height: 200,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          item(images[0], 'Interior'),
                          item(images[1], 'Back View'),
                          item(images[2], 'Side View'),
                        ],
                      ),
                    ),
                  const SizedBox(height: 40),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(
                          255,
                          180,
                          180,
                          180,
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        (status == 'Employee' || status == 'Manager')
                            ? 'Maintenance'
                            : 'Add',

                        style: TextStyle(
                          color: Color.fromARGB(255, 90, 90, 90),
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget item(String imagePath, String title) {
    return Container(
      width: 160,
      margin: const EdgeInsets.only(right: 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(
              imagePath,
              height: 120,
              width: 160,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 6),
          Container(
            color: Colors.black,
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
            child: Text(
              title,
              style: const TextStyle(
                color: Color.fromARGB(255, 222, 215, 215),
                fontSize: 16,
                fontFamily: 'Times New Roman',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
