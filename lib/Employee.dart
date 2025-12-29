import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:project_app/Manager.dart';
import 'package:project_app/Cars.dart';

class Employee extends StatelessWidget {
  const Employee({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          'Employee Login',
          style: TextStyle(
            fontFamily: 'Times New Roman',
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 167, 168, 166),
            shadows: [
              Shadow(
                blurRadius: 10,
                color: Color.fromRGBO(21, 22, 21, 0.533),
                offset: Offset(2, 2),
              ),
            ],
          ),
        ),

        const SizedBox(height: 30),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: TextField(
            textAlign: TextAlign.center,
            decoration: InputDecoration(
              hintText: 'Enter your email',
              filled: true,
              fillColor: const Color.fromARGB(
                255,
                171,
                168,
                168,
              ).withOpacity(0.1),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.all(20),
            ),
          ),
        ),

        const SizedBox(height: 20),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: TextField(
            obscureText: true,
            textAlign: TextAlign.center,
            decoration: InputDecoration(
              hintText: 'Enter your password',
              filled: true,
              fillColor: Colors.white.withOpacity(0.1),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.all(20),
            ),
          ),
        ),

        const SizedBox(height: 30),

        ElevatedButton(
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const Employeesignin()),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Color.fromARGB(67, 192, 192, 190),
            foregroundColor: Color.fromRGBO(0, 0, 0, 0.525),

            minimumSize: const Size(200, 50),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          child: const Text('Log in', style: TextStyle(fontSize: 18)),
        ),
      ],
    );
  }
}

class Employeesignin extends StatefulWidget {
  const Employeesignin({super.key});

  @override
  State<Employeesignin> createState() => _EmployeesigninState();
}

class _EmployeesigninState extends State<Employeesignin> {
  int currentIndex = 0;
  final PageController controller = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const Manager()),
            );
          },
        ),
        backgroundColor: Colors.black,
        title: Row(
          children: [
            Image.asset('assets/images/brand.png', height: 40),
            SizedBox(width: 10),

            Text(
              'Employee',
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
                image: AssetImage('assets/images/empoyeeback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Column(
            children: [
              ClipRect(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                  child: Container(
                    color: const Color.fromARGB(
                      255,
                      204,
                      189,
                      189,
                    ).withOpacity(0.4),
                    padding: EdgeInsets.symmetric(vertical: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        barItem(Icons.home, 'Home', 0),
                        barItem(Icons.build, 'Maintenance', 1),
                        barItem(Icons.directions_car, 'Cars', 2),
                        barItem(Icons.list_alt, 'Catalog', 3),
                        barItem(Icons.person, 'Profile', 4),
                      ],
                    ),
                  ),
                ),
              ),

              Expanded(child: pages()),
            ],
          ),
        ],
      ),
    );
  }

  Widget pages() {
    return PageView(
      controller: controller,
      onPageChanged: (index) {
        setState(() {
          currentIndex = index;
        });
      },

      children: [
        Home(),
        Maintenance(page: 'Employee'),
        Manage(page: 'Employee'), // directly use Manage widget here
        Cars(page: 'Employee'),
        MyProfile(),
      ],
    );
  }

  Widget barItem(IconData icon, String text, int index) {
    final bool active = currentIndex == index;

    return GestureDetector(
      onTap: () {
        controller.animateToPage(
          index,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      },
      child: Column(
        children: [
          Icon(
            icon,
            size: 30,
            color: active
                ? const Color.fromARGB(255, 0, 0, 0)
                : Colors.grey[700],
          ),
          Text(
            text,
            style: TextStyle(
              color: active
                  ? const Color.fromARGB(255, 0, 0, 0)
                  : Colors.grey[700],
            ),
          ),
        ],
      ),
    );
  }
}

class Cars extends StatelessWidget {
  final String page;
  const Cars({super.key, required this.page});

  @override
  Widget build(BuildContext context) {
    final Map<String, List<Map<String, String>>> carCategories = {
      'Luxury': [
        {'image': 'assets/images/RollsRoyce.png', 'name': 'Rolls Royce'},
        {'image': 'assets/images/maserati.png', 'name': 'Maserati'},
        {'image': 'assets/images/ferrari.png', 'name': 'Ferrari'},
        {'image': 'assets/images/lamp.png', 'name': 'Lamborghini'},
        {'image': 'assets/images/porsche.png', 'name': 'Porsche'},
        {'image': 'assets/images/mclaren.png', 'name': 'McLaren'},
        {'image': 'assets/images/astonmartin.png', 'name': 'Aston Martin'},
        {'image': 'assets/images/buggati.png', 'name': 'Bugatti'},
        {'image': 'assets/images/mercedes.png', 'name': 'Mercedes'},
        {'image': 'assets/images/bentley.png', 'name': 'Bentley'},
      ],
      'Competition': [
        {'image': 'assets/images/bmw.png', 'name': 'BMW'},
        {'image': 'assets/images/tesla.png', 'name': 'Tesla'},
        {'image': 'assets/images/audi.png', 'name': 'Audi'},
        {'image': 'assets/images/chevrolet.png', 'name': 'Chevrolet'},
        {'image': 'assets/images/mustang.png', 'name': 'Mustang'},
        {'image': 'assets/images/Jaguar.png', 'name': 'Jaguar'},
        {'image': 'assets/images/dodge.png', 'name': 'Dodge'},
      ],
      'Family': [
        {'image': 'assets/images/toyota.png', 'name': 'Toyota'},
        {'image': 'assets/images/honda.png', 'name': 'Honda'},
        {'image': 'assets/images/kia.png', 'name': 'Kia'},
        {'image': 'assets/images/ford.png', 'name': 'Ford'},
        {'image': 'assets/images/rangrover.png', 'name': 'Range Rover'},
        {'image': 'assets/images/jeep.png', 'name': 'Jeep'},
        {'image': 'assets/images/skoda.png', 'name': 'Skoda'},
        {'image': 'assets/images/Acura.png', 'name': 'Acura'},
        {'image': 'assets/images/nissan.png', 'name': 'Nissan'},
        {'image': 'assets/images/volkswagen.png', 'name': 'Volkswagen'},
        {'image': 'assets/images/subaru.png', 'name': 'Subaru'},
        {'image': 'assets/images/lexus.png', 'name': 'Lexus'},
      ],
    };

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              page == 'Manager'
                  ? 'assets/images/managerback.png'
                  : 'assets/images/empoyeeback.png',
              fit: BoxFit.cover,
            ),
          ),

          Positioned(
            top: 20,
            left: 20,
            right: 20,
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search...',
                filled: true,
                fillColor: Color.fromARGB(255, 160, 154, 154),
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Positioned(
            top: 90, // below the search bar
            left: 0,
            right: 0,
            bottom: 0,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: carCategories.entries.map((entry) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      entry.key,
                      style: const TextStyle(
                        fontFamily: 'Times New Roman',
                        fontSize: 22,
                        fontStyle: FontStyle.italic,
                        color: Color.fromARGB(255, 133, 131, 131),
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 160,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: entry.value.length,
                        itemBuilder: (context, index) {
                          final car = entry.value[index];

                          return Material(
                            color: const Color.fromARGB(0, 90, 84, 84),
                            borderRadius: BorderRadius.circular(22),
                            child: InkWell(
                              borderRadius: BorderRadius.circular(22),
                              splashColor: const Color.fromRGBO(
                                16,
                                46,
                                13,
                                0.20,
                              ),
                              highlightColor: const Color.fromRGBO(
                                16,
                                46,
                                13,
                                0.10,
                              ),
                              onTap: () {
                                String carName = car['name']!;
                                if (carName == 'Rolls Royce') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const RollsRoyce(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'BMW') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const BMW(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Maserati') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Maserati(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Range Rover') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const RangeRover(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Ferrari') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Ferrari(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Lamborghini') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          Lamborghini(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Bentley') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          Bentley(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Porsche') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          Porsche(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Mercedes') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Mercedes(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Aston Martin') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const astonmartin(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Bugatti') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Bugatti(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'McLaren') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const McLaren(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Audi') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Audi(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Dodge') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Dodge(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Jaguar') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Jaguar(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Mustang') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Mustang(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Chevrolet') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Chevrolet(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Jeep') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Jeep(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Honda') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Honda(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Toyota') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Toyota(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Kia') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Kia(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Ford') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Ford(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Skoda') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Skoda(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Tesla') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Tesla(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Acura') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Acura(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Nissan') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Nissan(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Volkswagen') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Volkswagen(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Subaru') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Subaru(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Lexus') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Lexus(status: 'Employee'),
                                    ),
                                  );
                                }
                              },
                              child: Container(
                                width: 150,
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(22),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.35),
                                      blurRadius: 10,
                                      offset: const Offset(0, 6),
                                    ),
                                  ],
                                ),
                                clipBehavior: Clip.antiAlias,
                                child: Column(
                                  children: [
                                    Expanded(
                                      child: Stack(
                                        children: [
                                          Positioned.fill(
                                            child: Image.asset(
                                              car['image']!,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                          Positioned.fill(
                                            child: Container(
                                              decoration: BoxDecoration(
                                                gradient: LinearGradient(
                                                  begin: Alignment.topCenter,
                                                  end: Alignment.bottomCenter,
                                                  colors: [
                                                    Colors.transparent,
                                                    Colors.black.withOpacity(
                                                      0.25,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Container(
                                      width: double.infinity,
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 8,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.black.withOpacity(0.75),
                                      ),
                                      child: Text(
                                        car['name']!,
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          fontFamily: 'Times New Roman',
                                          fontStyle: FontStyle.italic,
                                          fontSize: 14,
                                          letterSpacing: 0.8,
                                          color: Colors.white,
                                          shadows: [
                                            Shadow(
                                              color: Colors.black,
                                              offset: Offset(1, 1),
                                              blurRadius: 2,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 30),
                  ],
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class Manage extends StatelessWidget {
  final String page;
  const Manage({super.key, required this.page});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              page == 'Manager'
                  ? 'assets/images/managerback.png'
                  : 'assets/images/empoyeeback.png',
              fit: BoxFit.cover,
            ),
          ),

          Center(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 200,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey,
                    ),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AddCar(page: this.page),
                        ),
                      );
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'Add car',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Icon(Icons.add, color: Colors.black),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 25),
                SizedBox(
                  width: 200,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey,
                    ),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => Remove(page: this.page),
                        ),
                      );
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'Remove Car',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Icon(Icons.delete, color: Colors.black),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 25),
                SizedBox(
                  width: 200,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey,
                    ),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => UpdateCar(page: page),
                        ),
                      );
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'Update Car',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Icon(Icons.update, color: Colors.black),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 25),

                SizedBox(
                  width: 200,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey,
                    ),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => ViewCars(page: page)),
                      );
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'View Car',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Icon(Icons.view_agenda, color: Colors.black),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 25),
                SizedBox(
                  width: 200,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey,
                    ),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => RentedCars(page: page),
                        ),
                      );
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'Rented Cars',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Icon(
                          Icons.car_rental_rounded,
                          color: Colors.black,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class AddCar extends StatelessWidget {
  final String page;

  const AddCar({super.key, required this.page});
  final List<Map<String, String>> cars = const [
    {'image': 'assets/images/toyota.png', 'name': 'Toyota'},
    {'image': 'assets/images/honda.png', 'name': 'Honda'},
    {'image': 'assets/images/kia.png', 'name': 'Kia'},
    {'image': 'assets/images/ford.png', 'name': 'Ford'},
    {'image': 'assets/images/rangrover.png', 'name': 'Range Rover'},
    {'image': 'assets/images/jeep.png', 'name': 'Jeep'},
    {'image': 'assets/images/skoda.png', 'name': 'Skoda'},
    {'image': 'assets/images/Acura.png', 'name': 'Acura'},
    {'image': 'assets/images/nissan.png', 'name': 'Nissan'},
    {'image': 'assets/images/volkswagen.png', 'name': 'Volkswagen'},
    {'image': 'assets/images/subaru.png', 'name': 'Subaru'},
    {'image': 'assets/images/lexus.png', 'name': 'Lexus'},
    {'image': 'assets/images/bmw.png', 'name': 'BMW'},
    {'image': 'assets/images/tesla.png', 'name': 'Tesla'},
    {'image': 'assets/images/audi.png', 'name': 'Audi'},
    {'image': 'assets/images/chevrolet.png', 'name': 'Chevrolet'},
    {'image': 'assets/images/mustang.png', 'name': 'Mustang'},
    {'image': 'assets/images/Jaguar.png', 'name': 'Jaguar'},
    {'image': 'assets/images/dodge.png', 'name': 'Dodge'},
    {'image': 'assets/images/RollsRoyce.png', 'name': 'Rolls Royce'},
    {'image': 'assets/images/maserati.png', 'name': 'Maserati'},
    {'image': 'assets/images/ferrari.png', 'name': 'Ferrari'},
    {'image': 'assets/images/lamp.png', 'name': 'Lamborghini'},
    {'image': 'assets/images/porsche.png', 'name': 'Porsche'},
    {'image': 'assets/images/mclaren.png', 'name': 'McLaren'},
    {'image': 'assets/images/astonmartin.png', 'name': 'Aston Martin'},
    {'image': 'assets/images/buggati.png', 'name': 'Bugatti'},
    {'image': 'assets/images/mercedes.png', 'name': 'Mercedes'},
    {'image': 'assets/images/bentley.png', 'name': 'Bentley'},
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () {
            if (page == 'Employee') {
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
            Image.asset('assets/images/brand.png', height: 40),
            const SizedBox(width: 10),
            const Text(
              'WheelHouse',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(211, 173, 168, 168),
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              page == 'Manager'
                  ? 'assets/images/managerback.png'
                  : 'assets/images/empoyeeback.png',
              fit: BoxFit.cover,
            ),
          ),
          Positioned.fill(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: TextField(
                      textAlign: TextAlign.center,
                      decoration: InputDecoration(
                        hintText: 'Name of the Car',
                        filled: true,
                        fillColor: const Color.fromARGB(
                          255,
                          247,
                          245,
                          245,
                        ).withOpacity(0.1),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.all(20),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: TextField(
                      textAlign: TextAlign.center,
                      decoration: InputDecoration(
                        hintText: 'Colors',
                        filled: true,
                        fillColor: const Color.fromARGB(
                          255,
                          247,
                          245,
                          245,
                        ).withOpacity(0.1),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.all(20),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  Column(
                    children: [
                      Text(
                        'Select car Brand',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 20),
                      DropdownButton<String>(
                        dropdownColor: Colors.black,
                        hint: const Text(
                          'Select a car',
                          style: TextStyle(
                            color: Colors.grey, // هنا لون النص الرمادي
                          ),
                        ),

                        items: cars.map((car) {
                          return DropdownMenuItem<String>(
                            value: car['name'],
                            child: Row(
                              children: [
                                Image.asset(
                                  car['image']!,
                                  width: 40,
                                  height: 40,
                                ),
                                const SizedBox(width: 10),
                                Text(car['name']!),
                              ],
                            ),
                          );
                        }).toList(),
                        onChanged: (value) {},
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  SizedBox(
                    height: 220,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      children: [
                        uploadBox('Tap to upload Car Image'),
                        uploadBox('Tap to upload Car Side View Image'),
                        uploadBox('Tap to upload Car Interior View Image'),
                        uploadBox('Tap to upload Car Back View Image'),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(30),
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(
                          255,
                          180,
                          180,
                          180,
                        ),
                        padding: const EdgeInsets.symmetric(
                          vertical: 14,
                          horizontal: 20,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: const Text(
                        'Add Car',
                        style: TextStyle(
                          color: Color.fromARGB(255, 90, 90, 90),
                          fontSize: 18,
                          fontStyle: FontStyle.italic,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

Widget uploadBox(String text) {
  return Padding(
    padding: const EdgeInsets.only(right: 20),
    child: GestureDetector(
      onTap: () {},
      child: Container(
        width: 220,
        height: 200,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: const Color.fromARGB(255, 203, 194, 194),
        ),
        child: Center(
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey[700]),
          ),
        ),
      ),
    ),
  );
}

class UpdateCar extends StatelessWidget {
  final String page;

  const UpdateCar({super.key, required this.page});
  final List<Map<String, String>> cars = const [
    {'image': 'assets/images/toyota.png', 'name': 'Toyota'},
    {'image': 'assets/images/honda.png', 'name': 'Honda'},
    {'image': 'assets/images/kia.png', 'name': 'Kia'},
    {'image': 'assets/images/ford.png', 'name': 'Ford'},
    {'image': 'assets/images/rangrover.png', 'name': 'Range Rover'},
    {'image': 'assets/images/jeep.png', 'name': 'Jeep'},
    {'image': 'assets/images/skoda.png', 'name': 'Skoda'},
    {'image': 'assets/images/Acura.png', 'name': 'Acura'},
    {'image': 'assets/images/nissan.png', 'name': 'Nissan'},
    {'image': 'assets/images/volkswagen.png', 'name': 'Volkswagen'},
    {'image': 'assets/images/subaru.png', 'name': 'Subaru'},
    {'image': 'assets/images/lexus.png', 'name': 'Lexus'},
    {'image': 'assets/images/bmw.png', 'name': 'BMW'},
    {'image': 'assets/images/tesla.png', 'name': 'Tesla'},
    {'image': 'assets/images/audi.png', 'name': 'Audi'},
    {'image': 'assets/images/chevrolet.png', 'name': 'Chevrolet'},
    {'image': 'assets/images/mustang.png', 'name': 'Mustang'},
    {'image': 'assets/images/Jaguar.png', 'name': 'Jaguar'},
    {'image': 'assets/images/dodge.png', 'name': 'Dodge'},
    {'image': 'assets/images/RollsRoyce.png', 'name': 'Rolls Royce'},
    {'image': 'assets/images/maserati.png', 'name': 'Maserati'},
    {'image': 'assets/images/ferrari.png', 'name': 'Ferrari'},
    {'image': 'assets/images/lamp.png', 'name': 'Lamborghini'},
    {'image': 'assets/images/porsche.png', 'name': 'Porsche'},
    {'image': 'assets/images/mclaren.png', 'name': 'McLaren'},
    {'image': 'assets/images/astonmartin.png', 'name': 'Aston Martin'},
    {'image': 'assets/images/buggati.png', 'name': 'Bugatti'},
    {'image': 'assets/images/mercedes.png', 'name': 'Mercedes'},
    {'image': 'assets/images/bentley.png', 'name': 'Bentley'},
  ];
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () {
            if (page == 'Employee') {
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
            Image.asset('assets/images/brand.png', height: 40),
            const SizedBox(width: 10),
            const Text(
              'WheelHouse',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(211, 173, 168, 168),
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/empoyeeback.png',
              fit: BoxFit.cover,
            ),
          ),
          Positioned.fill(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: TextField(
                      textAlign: TextAlign.center,
                      decoration: InputDecoration(
                        hintText: 'Name of the Car',
                        filled: true,
                        fillColor: const Color.fromARGB(
                          255,
                          162,
                          148,
                          148,
                        ).withOpacity(0.1),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.all(20),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: TextField(
                      textAlign: TextAlign.center,
                      decoration: InputDecoration(
                        hintText: 'Colors',
                        filled: true,
                        fillColor: const Color.fromARGB(
                          255,
                          174,
                          165,
                          165,
                        ).withOpacity(0.1),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.all(20),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  Column(
                    children: [
                      Text(
                        'Select car Brand',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 20),
                      DropdownButton<String>(
                        dropdownColor: Colors.black,
                        hint: const Text(
                          'Select a car',
                          style: TextStyle(
                            color: Color.fromARGB(0, 225, 210, 210),
                          ),
                        ),

                        items: cars.map((car) {
                          return DropdownMenuItem<String>(
                            value: car['name'],
                            child: Row(
                              children: [
                                Image.asset(
                                  car['image']!,
                                  width: 40,
                                  height: 40,
                                ),
                                const SizedBox(width: 10),
                                Text(car['name']!),
                              ],
                            ),
                          );
                        }).toList(),
                        onChanged: (value) {},
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  SizedBox(
                    height: 220,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      children: [
                        uploadBox('Tap to upload Car Image'),
                        uploadBox('Tap to upload Car Side View Image'),
                        uploadBox('Tap to upload Car Interior View Image'),
                        uploadBox('Tap to upload Car Back View Image'),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(30),
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(
                          255,
                          180,
                          180,
                          180,
                        ),
                        padding: const EdgeInsets.symmetric(
                          vertical: 14,
                          horizontal: 20,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: const Text(
                        'Update Car',
                        style: TextStyle(
                          color: Color.fromARGB(255, 90, 90, 90),
                          fontSize: 18,
                          fontStyle: FontStyle.italic,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class Remove extends StatelessWidget {
  final String page;
  const Remove({super.key, required this.page});
  final List<Map<String, String>> cars = const [
    {'image': 'assets/images/toyota.png', 'name': 'Toyota'},
    {'image': 'assets/images/honda.png', 'name': 'Honda'},
    {'image': 'assets/images/kia.png', 'name': 'Kia'},
    {'image': 'assets/images/ford.png', 'name': 'Ford'},
    {'image': 'assets/images/rangrover.png', 'name': 'Range Rover'},
    {'image': 'assets/images/jeep.png', 'name': 'Jeep'},
    {'image': 'assets/images/skoda.png', 'name': 'Skoda'},
    {'image': 'assets/images/Acura.png', 'name': 'Acura'},
    {'image': 'assets/images/nissan.png', 'name': 'Nissan'},
    {'image': 'assets/images/volkswagen.png', 'name': 'Volkswagen'},
    {'image': 'assets/images/subaru.png', 'name': 'Subaru'},
    {'image': 'assets/images/lexus.png', 'name': 'Lexus'},
    {'image': 'assets/images/bmw.png', 'name': 'BMW'},
    {'image': 'assets/images/tesla.png', 'name': 'Tesla'},
    {'image': 'assets/images/audi.png', 'name': 'Audi'},
    {'image': 'assets/images/chevrolet.png', 'name': 'Chevrolet'},
    {'image': 'assets/images/mustang.png', 'name': 'Mustang'},
    {'image': 'assets/images/Jaguar.png', 'name': 'Jaguar'},
    {'image': 'assets/images/dodge.png', 'name': 'Dodge'},
    {'image': 'assets/images/RollsRoyce.png', 'name': 'Rolls Royce'},
    {'image': 'assets/images/maserati.png', 'name': 'Maserati'},
    {'image': 'assets/images/ferrari.png', 'name': 'Ferrari'},
    {'image': 'assets/images/lamp.png', 'name': 'Lamborghini'},
    {'image': 'assets/images/porsche.png', 'name': 'Porsche'},
    {'image': 'assets/images/mclaren.png', 'name': 'McLaren'},
    {'image': 'assets/images/astonmartin.png', 'name': 'Aston Martin'},
    {'image': 'assets/images/buggati.png', 'name': 'Bugatti'},
    {'image': 'assets/images/mercedes.png', 'name': 'Mercedes'},
    {'image': 'assets/images/bentley.png', 'name': 'Bentley'},
  ];
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () {
            if (page == 'Employee') {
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
            Image.asset('assets/images/brand.png', height: 40),
            const SizedBox(width: 10),
            const Text(
              'WheelHouse',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(211, 173, 168, 168),
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              page == 'Manager'
                  ? 'assets/images/managerback.png'
                  : 'assets/images/empoyeeback.png',
              fit: BoxFit.cover,
            ),
          ),
          Positioned.fill(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: TextField(
                      textAlign: TextAlign.center,
                      decoration: InputDecoration(
                        hintText: 'Name of the Car',
                        filled: true,
                        fillColor: const Color.fromARGB(
                          255,
                          162,
                          148,
                          148,
                        ).withOpacity(0.1),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.all(20),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: TextField(
                      textAlign: TextAlign.center,
                      decoration: InputDecoration(
                        hintText: 'Why you wanna to remove it ',
                        filled: true,
                        fillColor: const Color.fromARGB(
                          255,
                          174,
                          165,
                          165,
                        ).withOpacity(0.1),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.all(20),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  Column(
                    children: [
                      Text(
                        'Select car Brand',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 20),
                      DropdownButton<String>(
                        dropdownColor: Colors.black,
                        hint: const Text(
                          'Select a car',
                          style: TextStyle(
                            color: Color.fromARGB(0, 225, 210, 210),
                          ),
                        ),

                        items: cars.map((car) {
                          return DropdownMenuItem<String>(
                            value: car['name'],
                            child: Row(
                              children: [
                                Image.asset(
                                  car['image']!,
                                  width: 40,
                                  height: 40,
                                ),
                                const SizedBox(width: 10),
                                Text(car['name']!),
                              ],
                            ),
                          );
                        }).toList(),
                        onChanged: (value) {},
                      ),
                    ],
                  ),

                  Padding(
                    padding: const EdgeInsets.all(30),
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(
                          255,
                          180,
                          180,
                          180,
                        ),
                        padding: const EdgeInsets.symmetric(
                          vertical: 14,
                          horizontal: 20,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: const Text(
                        'Remove Car',
                        style: TextStyle(
                          color: Color.fromARGB(255, 90, 90, 90),
                          fontSize: 18,
                          fontStyle: FontStyle.italic,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class MyProfile extends StatelessWidget {
  const MyProfile({super.key});

  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/empoyeeback.png',
              fit: BoxFit.cover,
            ),
          ),

          Scaffold(
            backgroundColor: Colors.transparent,
            body: SafeArea(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: 40),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Text(
                        'Welcome Back UserName !',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.grey[400],
                          fontSize: 32,
                          fontStyle: FontStyle.italic,
                          fontFamily: 'Times New Roman',
                        ),
                      ),
                    ),

                    const SizedBox(height: 40),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 40),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.asset(
                          'assets/images/user.png',
                          height: 200,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),

                    const SizedBox(height: 40),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 40),
                      child: TextField(
                        decoration: InputDecoration(
                          labelText: 'Your Email',
                          filled: true,
                          fillColor: const Color.fromARGB(179, 224, 207, 207),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 40),
                      child: TextField(
                        decoration: InputDecoration(
                          labelText: 'Password',
                          prefixIcon: const Icon(Icons.lock),
                          filled: true,
                          fillColor: const Color.fromARGB(179, 224, 207, 207),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 40),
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
                        child: const Text(
                          'Save Changes',
                          style: TextStyle(
                            color: Color.fromARGB(255, 90, 90, 90),
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class mycart extends StatelessWidget {
  const mycart({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const Employeesignin()),
            );
          },
        ),
        backgroundColor: Colors.black,
        title: Row(
          children: const [
            Icon(
              Icons.shopping_cart,
              color: Color.fromARGB(255, 150, 142, 142),
            ),
            SizedBox(width: 10),
            Text(
              'My Cart',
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
          Positioned.fill(
            child: Image.asset(
              'assets/images/backgrounduser.png',
              fit: BoxFit.cover,
            ),
          ),
          Scaffold(
            backgroundColor: Colors.transparent,

            body: Column(
              children: [
                Expanded(child: Container()), // pushes button down
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 180, 180, 180),
                      padding: const EdgeInsets.symmetric(
                        vertical: 14,
                        horizontal: 40,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Verify',
                      style: TextStyle(
                        color: Color.fromARGB(255, 90, 90, 90),
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: Image.asset(
            'assets/images/empoyeeback.png',
            fit: BoxFit.cover,
          ),
        ),

        SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              statsItem(Icons.car_rental, 'Total Number of Cars', '20'),
              statsItem(Icons.key, 'Number of Rented Cars', '8'),
              statsItem(Icons.attach_money, 'Total Income Per Month', '45,000'),

              statsItem(Icons.directions_car, 'Number of Available Cars', '12'),
              statsItem(Icons.build, 'Number of Maintenance Cars', '3'),
              statsItem(Icons.person, 'Number of Customer Accounts', '50'),
              statsItem(Icons.delete, 'Number of Removed Cars', '5'),
            ],
          ),
        ),
      ],
    );
  }

  Widget statsItem(IconData icon, String title, String count) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Icon(icon, size: 30, color: Colors.white),
                const SizedBox(width: 15),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Text(
                  count,
                  style: const TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class Maintenance extends StatelessWidget {
  final String page;
  const Maintenance({super.key, required this.page});

  final List<Map<String, String>> cartItems = const [
    {
      'image': 'assets/images/bmwx6.png',
      'name': 'BMW X6',
      'breakdown': 'Engine making noise',
    },
    {
      'image': 'assets/images/bmwm4.png',
      'name': 'BMW M4',
      'breakdown': 'Battery dead',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              page == 'Manager'
                  ? 'assets/images/managerback.png'
                  : 'assets/images/empoyeeback.png',
              fit: BoxFit.cover,
            ),
          ),
          Column(
            children: [
              const SizedBox(height: 20),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: cartItems.length,
                  itemBuilder: (context, index) {
                    final item = cartItems[index];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.5),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Image.asset(
                                item['image']!,
                                width: 60,
                                height: 60,
                                fit: BoxFit.cover,
                              ),
                              const Spacer(),
                              IconButton(
                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.red,
                                ),
                                onPressed: () {
                                  // remove item from cart
                                },
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            item['name']!,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            item['breakdown']!,
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class RentedCars extends StatelessWidget {
  final String page;
  const RentedCars({super.key, required this.page});

  final List<Map<String, String>> cartItems = const [
    {
      'image': 'assets/images/bmwx6.png',
      'name': 'BMW X6',
      'User': 'Rand',
      'Date': '12-5-2025',
    },
    {
      'image': 'assets/images/bmwm4.png',
      'name': 'BMW M4',
      'User': 'Leqaa',
      'Date': '12-5-2025',
    },
    {
      'image': 'assets/images/765LT.png',
      'name': 'BMW M4',
      'User': 'Layal',
      'Date': '12-5-2025',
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
            if (page == 'Employee') {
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
            Image.asset('assets/images/brand.png', height: 40),
            const SizedBox(width: 10),
            const Text(
              'WheelHouse',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(211, 173, 168, 168),
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              page == 'Manager'
                  ? 'assets/images/managerback.png'
                  : 'assets/images/empoyeeback.png',
              fit: BoxFit.cover,
            ),
          ),
          Column(
            children: [
              const SizedBox(height: 20),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: cartItems.length,
                  itemBuilder: (context, index) {
                    final item = cartItems[index];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.5),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Image.asset(
                                item['image']!,
                                width: 60,
                                height: 60,
                                fit: BoxFit.cover,
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            item['name']!,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            item['User']!,
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 4),

                          Text(
                            item['Date']!,
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ViewCars extends StatelessWidget {
  final String page;

  ViewCars({super.key, required this.page});

  final List<String> brands = [
    'BMW',
    'Mercedes',
    'Rolls Royce',
    'Tesla',
    'Bentley',
    'Lexus',
    'Porsche',
    'Lamborghini',
    'Maserati',
    'Aston Martin',
    'McLaren',
    'Bugatti',
    'Audi',
    'Chevrolet',
    'Subaru',
    'Volkswagen',
    'Ford',
    'Toyota',
    'Jaguar',
    'Dodge',
  ];

  final List<List<Map<String, String>>> carsByBrand = [
    [
      {'image': 'assets/images/bmwx6.png', 'name': 'BMW X6', 'number': '22'},
      {'image': 'assets/images/bmwm4.png', 'name': 'BMW M4', 'number': '15'},
      {'image': 'assets/images/bmwz4.png', 'name': 'BMW Z4', 'number': '19'},
      {'image': 'assets/images/bmwx3.png', 'name': 'BMW X3', 'number': '19'},
      {'image': 'assets/images/bmwi8.png', 'name': 'BMW i8', 'number': '7'},
      {'image': 'assets/images/bmwx7.png', 'name': 'BMW X7', 'number': '18'},
      {
        'image': 'assets/images/bmw7.png',
        'name': 'BMW 7 Series',
        'number': '12',
      },
    ],
    [
      {
        'image': 'assets/images/AMGGT.png',
        'name': 'Mercedes-AMG GT',
        'number': '12',
      },
      {
        'image': 'assets/images/sclass.png',
        'name': 'Mercedes-Benz S-Class',
        'number': '12',
      },
      {
        'image': 'assets/images/gclass.png',
        'name': 'Mercedes-Benz G-Class',
        'number': '12',
      },
      {
        'image': 'assets/images/aclass.png',
        'name': 'Mercedes-Benz A-Class',
        'number': '12',
      },
      {
        'image': 'assets/images/eclass.png',
        'name': 'Mercedes-Benz E-Class',
        'number': '12',
      },
      {
        'image': 'assets/images/CClass.png',
        'name': 'Mercedes-Benz C-Class',
        'number': '12',
      },
    ],
    [
      {
        'image': 'assets/images/silver.png',
        'name': 'Rolls Royce Silver Shadow',
        'number': '5',
      },
      {
        'image': 'assets/images/dawn.png',
        'name': 'Rolls Royce Dawn',
        'number': '16',
      },
      {
        'image': 'assets/images/ghost.png',
        'name': 'Rolls Royce Ghost',
        'number': '12',
      },
      {
        'image': 'assets/images/phantom.png',
        'name': 'Rolls Royce Phantom',
        'number': '7',
      },
      {
        'image': 'assets/images/cullinan.png',
        'name': 'Rolls Royce Cullinan',
        'number': '10',
      },
    ],
    [
      {
        'image': 'assets/images/TModel S.png',
        'name': 'Tesla Model S',
        'number': '15',
      },
      {
        'image': 'assets/images/Model 3.png',
        'name': 'Tesla Model 3',
        'number': '13',
      },
      {
        'image': 'assets/images/Model X.png',
        'name': 'Tesla Model X',
        'number': '10',
      },
      {
        'image': 'assets/images/Model Y.png',
        'name': 'Tesla Model Y',
        'number': '15',
      },
      {
        'image': 'assets/images/Cybertruck.png',
        'name': 'Tesla Cybertruck',
        'number': '4',
      },
      {
        'image': 'assets/images/Roadster.png',
        'name': 'Tesla Roadster',
        'number': '12',
      },
    ],
    [
      {
        'image': 'assets/images/ContinentalGT.png',
        'name': 'Bentley Continental GT',
        'number': '9',
      },
      {
        'image': 'assets/images/FlyingSpur.png',
        'name': 'Bentley Flying Spur',
        'number': '5',
      },
      {
        'image': 'assets/images/Mulsanne.png',
        'name': 'Bentley Mulsanne',
        'number': '12',
      },
      {
        'image': 'assets/images/Bentayga.png',
        'name': 'Bentley Bentayga',
        'number': '8',
      },
    ],
    [
      {'image': 'assets/images/RX.png', 'name': 'Lexus RX', 'number': '12'},
      {'image': 'assets/images/ES.png', 'name': 'Lexus ES', 'number': '12'},
      {'image': 'assets/images/NX.png', 'name': 'Lexus NX', 'number': '12'},
      {'image': 'assets/images/LS.png', 'name': 'Lexus LS', 'number': '12'},
      {'image': 'assets/images/GX.png', 'name': 'Lexus GX', 'number': '12'},
      {'image': 'assets/images/LX.png', 'name': 'Lexus LX', 'number': '12'},
      {'image': 'assets/images/RC.png', 'name': 'Lexus RC', 'number': '12'},
    ],
    [
      {'image': 'assets/images/911.png', 'name': 'Porsche 911', 'number': '14'},
      {
        'image': 'assets/images/Cayenne.png',
        'name': 'Porsche Cayenne',
        'number': '18',
      },
      {
        'image': 'assets/images/Macan.png',
        'name': 'Porsche Macan',
        'number': '21',
      },
      {
        'image': 'assets/images/Panamera.png',
        'name': 'Porsche Panamera',
        'number': '11',
      },
      {
        'image': 'assets/images/718 Boxster.png',
        'name': 'Porsche 718 Boxster',
        'number': '9',
      },
      {
        'image': 'assets/images/718 Cayman.png',
        'name': 'Porsche 718 Cayman',
        'number': '10',
      },
    ],
    [
      {
        'image': 'assets/images/aventador.png',
        'name': 'Lamborghini Aventador',
        'number': '6',
      },
      {
        'image': 'assets/images/huracan.png',
        'name': 'Lamborghini Huracán',
        'number': '12',
      },
      {
        'image': 'assets/images/urus.png',
        'name': 'Lamborghini Urus',
        'number': '17',
      },
      {
        'image': 'assets/images/gallardo.png',
        'name': 'Lamborghini Gallardo',
        'number': '8',
      },
      {
        'image': 'assets/images/sian.png',
        'name': 'Lamborghini Sián',
        'number': '3',
      },
      {
        'image': 'assets/images/murcielago.png',
        'name': 'Lamborghini Murciélago',
        'number': '5',
      },
      {
        'image': 'assets/images/reventon.png',
        'name': 'Lamborghini Reventón',
        'number': '2',
      },
      {
        'image': 'assets/images/centenario.png',
        'name': 'Lamborghini Centenario',
        'number': '1',
      },
      {
        'image': 'assets/images/diablo.png',
        'name': 'Lamborghini Diablo',
        'number': '4',
      },
    ],
    [
      {
        'image': 'assets/images/ghibli.png',
        'name': 'Maserati Ghibli',
        'number': '13',
      },
      {
        'image': 'assets/images/levante.png',
        'name': 'Maserati Levante',
        'number': '16',
      },
      {
        'image': 'assets/images/quattroporte.png',
        'name': 'Maserati Quattroporte',
        'number': '7',
      },
      {
        'image': 'assets/images/granCabrio.png',
        'name': 'Maserati GranCabrio',
        'number': '5',
      },
      {
        'image': 'assets/images/alfieri.png',
        'name': 'Maserati Alfieri',
        'number': '3',
      },
      {
        'image': 'assets/images/merak.png',
        'name': 'Maserati Merak',
        'number': '4',
      },
    ],
    [
      {
        'image': 'assets/images/DB5.png',
        'name': 'Aston Martin DB5',
        'number': '6',
      },
      {
        'image': 'assets/images/Vanquish.png',
        'name': 'Aston Martin Vanquish',
        'number': '8',
      },
      {
        'image': 'assets/images/Rapide.png',
        'name': 'Aston Martin Rapide',
        'number': '5',
      },
      {
        'image': 'assets/images/Valkyrie.png',
        'name': 'Aston Martin Valkyrie',
        'number': '2',
      },
      {
        'image': 'assets/images/DBSSuperleggera.png',
        'name': ' DBS Superleggera',
        'number': '4',
      },
    ],
    [
      {'image': 'assets/images/f1.png', 'name': 'McLaren F1', 'number': '5'},
      {
        'image': 'assets/images/720S.png',
        'name': 'McLaren 720S',
        'number': '7',
      },
      {
        'image': 'assets/images/650S.png',
        'name': 'McLaren 650S',
        'number': '6',
      },
      {
        'image': 'assets/images/Senna.png',
        'name': 'McLaren Senna',
        'number': '4',
      },
      {
        'image': 'assets/images/artura.png',
        'name': 'McLaren Artura',
        'number': '3',
      },
      {
        'image': 'assets/images/Elva.png',
        'name': 'McLaren Elva',
        'number': '2',
      },
      {
        'image': 'assets/images/765LT.png',
        'name': 'McLaren 765LT',
        'number': '1',
      },
    ],
    [
      {
        'image': 'assets/images/veyron.png',
        'name': 'Bugatti Veyron',
        'number': '5',
      },
      {
        'image': 'assets/images/chiron.png',
        'name': 'Bugatti Chiron',
        'number': '4',
      },
      {
        'image': 'assets/images/divo.png',
        'name': 'Bugatti Divo',
        'number': '3',
      },
      {
        'image': 'assets/images/EB110.png',
        'name': 'Bugatti EB110',
        'number': '2',
      },
      {
        'image': 'assets/images/LaVoitureNoire.png',
        'name': 'Bugatti La Voiture Noire',
        'number': '1',
      },
    ],
    [
      {'image': 'assets/images/A4.png', 'name': 'Audi A4', 'number': '6'},
      {'image': 'assets/images/TT.png', 'name': 'Audi TT', 'number': '5'},
      {'image': 'assets/images/AudiQ7.png', 'name': 'Audi Q7', 'number': '4'},
      {'image': 'assets/images/AudiR8.png', 'name': 'Audi R8', 'number': '3'},
      {
        'image': 'assets/images/e-tronGT.png',
        'name': 'Audi e-tron GT',
        'number': '2',
      },
      {'image': 'assets/images/AudiRS6.png', 'name': 'Audi RS6', 'number': '1'},
      {'image': 'assets/images/AudiQ3.png', 'name': 'Audi Q3', 'number': '7'},
    ],
    [
      {
        'image': 'assets/images/ChevroletCamaro.png',
        'name': 'Chevrolet Camaro',
        'number': '5',
      },
      {
        'image': 'assets/images/ChevroletCorvette.png',
        'name': 'Chevrolet Corvette',
        'number': '6',
      },
      {
        'image': 'assets/images/Silverad.png',
        'name': 'Chevrolet Silverado',
        'number': '4',
      },
      {
        'image': 'assets/images/Tahoe.png',
        'name': 'Chevrolet Tahoe',
        'number': '3',
      },
      {
        'image': 'assets/images/Impala.png',
        'name': 'Chevrolet Impala 1964',
        'number': '2',
      },
      {
        'image': 'assets/images/Cruze.png',
        'name': 'Chevrolet Cruze',
        'number': '1',
      },
      {
        'image': 'assets/images/Blazer.png',
        'name': 'Chevrolet Blazer',
        'number': '7',
      },
    ],
    [
      {
        'image': 'assets/images/Outback.png',
        'name': 'Subaru Outback',
        'number': '6',
      },
      {
        'image': 'assets/images/Forester.png',
        'name': 'Subaru Forester',
        'number': '5',
      },
      {
        'image': 'assets/images/Crosstrek.png',
        'name': 'Subaru Crosstrek',
        'number': '4',
      },
      {
        'image': 'assets/images/Legacy.png',
        'name': 'Subaru Legacy',
        'number': '3',
      },
      {'image': 'assets/images/BRZ.png', 'name': 'Subaru BRZ', 'number': '2'},
      {'image': 'assets/images/WRX.png', 'name': 'Subaru WRX', 'number': '1'},
    ],
    [
      {
        'image': 'assets/images/Jetta.png',
        'name': 'Volkswagen Jetta',
        'number': '7',
      },
      {
        'image': 'assets/images/Passat.png',
        'name': 'Volkswagen Passat',
        'number': '6',
      },
      {
        'image': 'assets/images/Tiguan.png',
        'name': 'Volkswagen Tiguan',
        'number': '5',
      },
      {
        'image': 'assets/images/Atlas.png',
        'name': 'Volkswagen Atlas',
        'number': '4',
      },
      {
        'image': 'assets/images/Beetle.png',
        'name': 'Volkswagen Beetle',
        'number': '3',
      },
      {
        'image': 'assets/images/Polo.png',
        'name': 'Volkswagen Polo',
        'number': '2',
      },
      {
        'image': 'assets/images/Arteon.png',
        'name': 'Volkswagen Arteon',
        'number': '1',
      },
    ],
    [
      {'image': 'assets/images/F‑150.png', 'name': 'Ford F‑150', 'number': '8'},
      {
        'image': 'assets/images/Explorer.png',
        'name': 'Ford Explorer',
        'number': '7',
      },
      {
        'image': 'assets/images/Escape.png',
        'name': 'Ford Escape',
        'number': '6',
      },
      {
        'image': 'assets/images/Ranger.png',
        'name': 'Ford Ranger',
        'number': '5',
      },
      {
        'image': 'assets/images/Bronco.png',
        'name': 'Ford Bronco',
        'number': '4',
      },
      {
        'image': 'assets/images/Fusion.png',
        'name': 'Ford Fusion',
        'number': '3',
      },
      {'image': 'assets/images/Edge.png', 'name': 'Ford Edge', 'number': '2'},
      {
        'image': 'assets/images/Expedition.png',
        'name': 'Ford Expedition',
        'number': '1',
      },
    ],
    [
      {
        'image': 'assets/images/Supra.png',
        'name': 'Toyota Supra',
        'number': '6',
      },
      {
        'image': 'assets/images/LandCruiser.png',
        'name': 'Toyota Land Cruiser',
        'number': '5',
      },
      {'image': 'assets/images/RAV4.png', 'name': 'Toyota RAV4', 'number': '4'},
      {
        'image': 'assets/images/Highlander.png',
        'name': 'Toyota Highlander',
        'number': '3',
      },
      {
        'image': 'assets/images/Tacoma.png',
        'name': 'Toyota Tacoma',
        'number': '2',
      },
      {
        'image': 'assets/images/4Runner.png',
        'name': 'Toyota 4Runner',
        'number': '1',
      },
    ],
    [
      {
        'image': 'assets/images/F‑Type.png',
        'name': 'Jaguar F‑Type',
        'number': '6',
      },
      {'image': 'assets/images/XE.png', 'name': 'Jaguar XE', 'number': '5'},
      {'image': 'assets/images/XJ.png', 'name': 'Jaguar XJ', 'number': '4'},
      {
        'image': 'assets/images/E‑Pace.png',
        'name': 'Jaguar E‑Pace',
        'number': '3',
      },
      {
        'image': 'assets/images/F‑Pace.png',
        'name': 'Jaguar F‑Pace',
        'number': '2',
      },
      {
        'image': 'assets/images/I‑Pace.png',
        'name': 'Jaguar I‑Pace',
        'number': '1',
      },
    ],
    [
      {
        'image': 'assets/images/Charge.png',
        'name': 'Dodge Charger',
        'number': '6',
      },
      {
        'image': 'assets/images/Challenger.png',
        'name': 'Dodge Challenger',
        'number': '5',
      },
      {
        'image': 'assets/images/Journey.png',
        'name': 'Dodge Journey',
        'number': '4',
      },
      {
        'image': 'assets/images/Ram1500.png',
        'name': 'Dodge Ram 1500',
        'number': '3',
      },
      {
        'image': 'assets/images/DodgeDart.png',
        'name': 'Dodge Dart',
        'number': '2',
      },
      {
        'image': 'assets/images/DodgeViper.png',
        'name': 'Dodge Viper',
        'number': '1',
      },
    ],
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () {
            if (page == 'Employee') {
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
            Image.asset('assets/images/brand.png', height: 40),
            const SizedBox(width: 10),
            const Text(
              'WheelHouse',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(211, 173, 168, 168),
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              page == 'Manager'
                  ? 'assets/images/managerback.png'
                  : 'assets/images/empoyeeback.png',
              fit: BoxFit.cover,
            ),
          ),
          Stack(
            children: [
              Positioned.fill(
                child: Image.asset(
                  page == 'Manager'
                      ? 'assets/images/managerback.png'
                      : 'assets/images/empoyeeback.png',
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                top: 20,
                left: 20,
                right: 20,
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search...',
                    filled: true,
                    fillColor: const Color.fromARGB(255, 160, 154, 154),
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 90, // start below search bar
                left: 0,
                right: 0,
                bottom: 0,
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  itemCount: brands.length,
                  itemBuilder: (context, brandIndex) {
                    final brandName = brands[brandIndex];
                    final cars = carsByBrand[brandIndex];
                    return Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            brandName,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          ...cars.map(
                            (car) => Padding(
                              padding: const EdgeInsets.symmetric(vertical: 4),
                              child: Row(
                                children: [
                                  Image.asset(
                                    car['image']!,
                                    width: 80,
                                    height: 60,
                                    fit: BoxFit.cover,
                                  ),
                                  const SizedBox(width: 16),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        car['name']!,
                                        style: const TextStyle(
                                          color: Color.fromARGB(
                                            255,
                                            229,
                                            227,
                                            227,
                                          ),
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        car['number']!,
                                        style: const TextStyle(
                                          color: Color.fromARGB(
                                            255,
                                            229,
                                            227,
                                            227,
                                          ),
                                          fontSize: 16,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
