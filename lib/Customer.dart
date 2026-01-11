import 'dart:io';

import 'package:project_app/Register.dart';
import 'package:flutter/material.dart';
import 'package:project_app/Manager.dart'; // <-- clientsList

import 'cart_item.dart'; // <-- cartItems
import 'Rental.dart';
import 'Client.dart';
import 'ar.dart';

class Customer extends StatelessWidget {
  const Customer({super.key});

  get id => null;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          'Customer Login',
          style: TextStyle(
            fontFamily: 'Times New Roman',
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 184, 182, 182),
            shadows: [
              Shadow(
                blurRadius: 10,
                color: Color.fromRGBO(11, 11, 11, 0.533),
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
            obscureText: true,
            textAlign: TextAlign.center,
            decoration: InputDecoration(
              hintText: 'Enter your password',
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

        const SizedBox(height: 30),
        TextButton(
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => createaccount(),
              ), // remove const
            );
          },
          style: TextButton.styleFrom(
            foregroundColor: Color.fromRGBO(59, 109, 55, 0.525),
            splashFactory: NoSplash.splashFactory,
          ),
          child: const Text(
            'Create Account',
            style: TextStyle(
              color: Color.fromRGBO(0, 0, 0, 0.529),
              fontFamily: 'Times New Roman',
              fontStyle: FontStyle.italic, // slanting
              decoration: TextDecoration.underline,
            ),
          ),
        ),

        TextButton(
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => Register(),
              ), // remove const
            );
          },
          style: TextButton.styleFrom(
            foregroundColor: Color.fromRGBO(0, 0, 0, 0.525),
            splashFactory: NoSplash.splashFactory,
          ),
          child: const Text(
            'Sign in As Register?',
            style: TextStyle(
              color: Color.fromRGBO(0, 0, 0, 0.529),
              fontFamily: 'Times New Roman',
              fontStyle: FontStyle.italic,
              decoration: TextDecoration.underline,
            ),
          ),
        ),

        ElevatedButton(
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const CustomerSign()),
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

class CustomerSign extends StatefulWidget {
  const CustomerSign({super.key});

  @override
  State<CustomerSign> createState() => Customerstatus();
}

class Customerstatus extends State<CustomerSign> {
  int currentPage = 0; // track the page indicator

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
      endDrawer: Drawer(
        child: Stack(
          children: [
            Container(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/sidebar.png'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Column(
              children: [
                Container(
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/images/sidebar.png'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const DrawerHeader(
                  decoration: BoxDecoration(color: Colors.transparent),
                  child: Text(
                    'My Account',
                    style: TextStyle(
                      fontFamily: 'Times New Roman',
                      fontStyle: FontStyle.italic,
                      color: Color.fromARGB(255, 231, 225, 225),
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Expanded(
                  child: ListView(
                    padding: EdgeInsets.zero,
                    children: [
                      ListTile(
                        leading: const Icon(
                          Icons.person,
                          color: Color.fromARGB(255, 231, 225, 225),
                        ),
                        title: const Text(
                          'Profile',
                          style: TextStyle(
                            color: Color.fromARGB(255, 231, 225, 225),
                          ),
                        ),
                        onTap: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const Profile(),
                            ),
                          );
                        },
                      ),
                      ListTile(
                        leading: const Icon(
                          Icons.call,
                          color: Color.fromARGB(255, 231, 225, 225),
                        ),
                        title: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'Call Us',
                              style: TextStyle(
                                color: Color.fromARGB(255, 231, 225, 225),
                              ),
                            ),
                            SizedBox(height: 6),
                            Padding(
                              padding: EdgeInsets.only(left: 12),
                              child: Text(
                                'Email: WheelHouse@email.com',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(left: 12),
                              child: Text(
                                'Phone: +596123456789',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      ListTile(
                        leading: const Icon(
                          Icons.shopping_cart,
                          color: Color.fromARGB(255, 185, 179, 179),
                        ),
                        title: const Text(
                          'My Cart',
                          style: TextStyle(
                            color: Color.fromARGB(255, 185, 179, 179),
                          ),
                        ),
                        onTap: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const MyCart(),
                            ),
                          );
                        },
                      ),
                      ListTile(
                        leading: const Icon(
                          Icons.logout,
                          color: Color.fromARGB(255, 185, 179, 179),
                        ),
                        title: const Text(
                          'Logout',
                          style: TextStyle(
                            color: Color.fromARGB(255, 185, 179, 179),
                          ),
                        ),
                        onTap: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const Manager(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),

      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/dark.png'),
                fit: BoxFit.cover,
              ),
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
                                final String brandName = car['name']!;

                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        BrandCarsPage(brandName: brandName),
                                  ),
                                );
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

class BrandCarsPage extends StatelessWidget {
  final String brandName;

  const BrandCarsPage({super.key, required this.brandName});

  ImageProvider carImageProvider(String path) {
    if (path.startsWith('assets/')) {
      return AssetImage(path);
    } else {
      return FileImage(File(path));
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<ar> brandCars = carsList
        .where((car) => car.brand == brandName)
        .toList();

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          brandName,
          style: const TextStyle(
            fontFamily: 'Times New Roman',
            fontStyle: FontStyle.italic,
          ),
        ),
        centerTitle: true,
      ),
      body: brandCars.isEmpty
          ? const Center(
              child: Text(
                'No cars available',
                style: TextStyle(color: Colors.white70),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: brandCars.length,
              itemBuilder: (context, index) {
                final car = brandCars[index];

                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CarDetails(car: car),
                      ),
                    );
                  },
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 20),
                    height: 230,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      image: DecorationImage(
                        image: carImageProvider(car.mainImage),
                        fit: BoxFit.cover,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.4),
                          blurRadius: 10,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(22),
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withOpacity(0.8),
                          ],
                        ),
                      ),
                      padding: const EdgeInsets.all(14),
                      alignment: Alignment.bottomLeft,
                      child: Text(
                        car.name,
                        style: const TextStyle(
                          fontFamily: 'Times New Roman',
                          fontSize: 20,
                          fontStyle: FontStyle.italic,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}

class CarDetails extends StatelessWidget {
  final ar car;

  const CarDetails({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          car.brand,
          style: const TextStyle(
            fontFamily: 'Times New Roman',
            fontStyle: FontStyle.italic,
          ),
        ),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// ================= MAIN IMAGE =================
            ClipRRect(
              borderRadius: BorderRadius.circular(22),
              child: Image.file(
                File(car.mainImage),
                height: 230,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 16),

            /// ================= DETAILS =================
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.6),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  infoRow('Name', car.name),
                  infoRow('Available', car.rented ? 'No' : 'Yes'),
                  infoRow('Price per day', '${car.price} ₪'),
                  infoRow('Color', car.color),
                  infoRow('Fuel', car.fual == 0 ? 'Electric' : 'Fuel'),
                  infoRow('Top Speed', '${car.topspeed} km/h'),
                ],
              ),
            ),

            const SizedBox(height: 24),

            /// ================= EXTRA IMAGES =================
            Row(
              children: [
                Expanded(child: imageCard(car.sideImage, 'Side View')),
                const SizedBox(width: 12),
                Expanded(child: imageCard(car.interiorImage, 'Interior')),
                const SizedBox(width: 12),
                Expanded(child: imageCard(car.backImage, 'Back View')),
              ],
            ),

            const SizedBox(height: 30),

            /// ================= ADD BUTTON =================
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey.shade300,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                onPressed: () {
                  _showRentDialog(context, car);
                },

                child: const Text(
                  'Add',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showRentDialog(BuildContext context, ar car) {
    DateTime? startDate;
    DateTime? endDate;
    int totalDays = 0;
    double totalPrice = 0;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              backgroundColor: Colors.black,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: const Text(
                'Select Rental Dates',
                style: TextStyle(color: Colors.white),
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  /// START DATE
                  ListTile(
                    leading: const Icon(Icons.date_range, color: Colors.white),
                    title: Text(
                      startDate == null
                          ? 'Select start date'
                          : startDate!.toLocal().toString().split(' ')[0],
                      style: const TextStyle(color: Colors.white),
                    ),
                    onTap: () async {
                      final picked = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime.now(),
                        lastDate: DateTime.now().add(const Duration(days: 365)),
                      );

                      if (picked != null) {
                        setState(() {
                          startDate = picked;

                          // reset end date if invalid
                          if (endDate != null &&
                              endDate!.isBefore(startDate!)) {
                            endDate = null;
                            totalDays = 0;
                            totalPrice = 0;
                          }
                        });
                      }
                    },
                  ),

                  /// END DATE
                  ListTile(
                    leading: const Icon(Icons.event, color: Colors.white),
                    title: Text(
                      endDate == null
                          ? 'Select end date'
                          : endDate!.toLocal().toString().split(' ')[0],
                      style: const TextStyle(color: Colors.white),
                    ),
                    onTap: startDate == null
                        ? null
                        : () async {
                            final picked = await showDatePicker(
                              context: context,
                              initialDate: startDate!.add(
                                const Duration(days: 1),
                              ),
                              firstDate: startDate!.add(
                                const Duration(days: 1),
                              ),
                              lastDate: DateTime.now().add(
                                const Duration(days: 365),
                              ),
                            );

                            if (picked != null) {
                              setState(() {
                                endDate = picked;
                                totalDays = endDate!
                                    .difference(startDate!)
                                    .inDays;
                                totalPrice = (totalDays * car.price).toDouble();
                              });
                            }
                          },
                  ),

                  const SizedBox(height: 10),

                  /// SUMMARY
                  if (totalDays > 0)
                    Column(
                      children: [
                        Text(
                          'Days: $totalDays',
                          style: const TextStyle(color: Colors.white70),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Total Price: $totalPrice ₪',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                ],
              ),

              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed:
                      (startDate == null || endDate == null || totalDays <= 0)
                      ? null
                      : () {
                          // ✅ ADD TO CART / SAVE RENT
                          Navigator.pop(context);

                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Car added successfully'),
                            ),
                          );
                        },
                  child: const Text('Confirm'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  /// ================= INFO ROW =================
  Widget infoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '$title:',
            style: const TextStyle(color: Colors.white70, fontSize: 15),
          ),
          Text(
            value,
            style: const TextStyle(color: Colors.white, fontSize: 15),
          ),
        ],
      ),
    );
  }

  /// ================= IMAGE CARD =================
  Widget imageCard(String imagePath, String title) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.file(
            File(imagePath),
            height: 110,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          title,
          style: const TextStyle(
            color: Colors.white70,
            fontFamily: 'Times New Roman',
            fontSize: 13,
          ),
        ),
      ],
    );
  }
}

class Profile extends StatelessWidget {
  const Profile({Key? key}) : super(key: key);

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
              MaterialPageRoute(builder: (context) => const CustomerSign()),
            );
          },
        ),
        backgroundColor: Colors.black,
        title: Row(
          children: const [
            Icon(Icons.person, color: Color.fromARGB(255, 150, 142, 142)),
            SizedBox(width: 10),
            Text(
              'Customer',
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

class MyCart extends StatefulWidget {
  const MyCart({super.key});

  @override
  State<MyCart> createState() => _MyCartState();
}

class _MyCartState extends State<MyCart> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'My Cart',
          style: TextStyle(
            fontFamily: 'Times New Roman',
            fontStyle: FontStyle.italic,
          ),
        ),
        centerTitle: true,
      ),

      body: cartItems.isEmpty
          ? const Center(
              child: Text(
                'Cart is empty',
                style: TextStyle(color: Colors.white70),
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: cartItems.length,
                    itemBuilder: (context, index) {
                      final item = cartItems[index];

                      return Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.6),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            /// IMAGE
                            ClipRRect(
                              borderRadius: const BorderRadius.horizontal(
                                left: Radius.circular(16),
                              ),
                              child: Image.file(
                                File(item.car.mainImage),
                                width: 90,
                                height: 90,
                                fit: BoxFit.cover,
                              ),
                            ),

                            const SizedBox(width: 12),

                            /// INFO
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.car.name,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    'From: ${item.startDate.toString().substring(0, 10)}',
                                    style: const TextStyle(
                                      color: Colors.white70,
                                    ),
                                  ),
                                  Text(
                                    'To: ${item.endDate.toString().substring(0, 10)}',
                                    style: const TextStyle(
                                      color: Colors.white70,
                                    ),
                                  ),
                                  Text(
                                    'Total: ${item.totalPrice} ₪',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            /// DELETE
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () {
                                setState(() {
                                  cartItems.removeAt(index);
                                });
                              },
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),

                /// VERIFY BUTTON (Stylish)
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: GestureDetector(
                    onTap: cartItems.isEmpty ? null : _verifyRental,
                    child: Container(
                      height: 55,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        gradient: LinearGradient(
                          colors: cartItems.isEmpty
                              ? [Colors.grey.shade700, Colors.grey.shade600]
                              : [Colors.white, Colors.grey.shade400],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.5),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(Icons.verified, color: Colors.black),
                          SizedBox(width: 8),
                          Text(
                            'Verify Rental',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  /// ================= VERIFY LOGIC =================
  void _verifyRental() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirm'),
        content: const Text('Are you sure you want to rent these cars?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              _confirmRental();
              Navigator.pop(context);
            },
            child: const Text('Confirm'),
          ),
        ],
      ),
    );
  }

  void _confirmRental() {
    final Client currentClient = clientsList.first; // مثال

    for (var item in cartItems) {
      item.car.rented = true;

      rentalsList.add(
        Rental(
          car: item.car,
          startDate: item.startDate,
          endDate: item.endDate,
          totalPrice: item.totalPrice,
          client: currentClient,
        ),
      );
    }

    setState(() {
      cartItems.clear();
    });
  }
}

class createaccount extends StatelessWidget {
  const createaccount({super.key});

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
          children: const [
            Icon(Icons.person, color: Color.fromARGB(255, 150, 142, 142)),
            SizedBox(width: 10),
            Text(
              'Customer',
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
            child: Stack(
              children: [
                Positioned.fill(
                  child: Image.asset(
                    'assets/images/usercreate.png',
                    fit: BoxFit.cover,
                    alignment: Alignment.center,
                  ),
                ),
                Scaffold(
                  backgroundColor: Colors.transparent,
                  body: SafeArea(
                    child: Stack(
                      children: [
                        Align(
                          alignment: Alignment.topCenter,
                          child: Padding(
                            padding: const EdgeInsets.only(top: 40),
                            child: RichText(
                              textAlign: TextAlign.center,
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: 'Welcome to ',
                                    style: TextStyle(
                                      color: Colors.grey[400],
                                      fontSize: 32,
                                      fontStyle: FontStyle.italic,
                                      fontFamily: 'Times New Roman',
                                      fontWeight: FontWeight.normal,
                                    ),
                                  ),
                                  TextSpan(
                                    text: 'WheelHouse',
                                    style: TextStyle(
                                      color: Color.fromARGB(255, 166, 8, 8),
                                      fontSize: 32,
                                      fontStyle: FontStyle.italic,
                                      fontFamily: 'Times New Roman',
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  WidgetSpan(
                                    child: Padding(
                                      padding: const EdgeInsets.only(left: 8.0),
                                      child: Image.asset(
                                        'assets/images/brand.png', // your brand image
                                        width: 40,
                                        height: 40,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        // User image import button
                        Align(
                          alignment: Alignment.topCenter,
                          child: Padding(
                            padding: const EdgeInsets.only(
                              top: 120,
                              left: 40,
                              right: 40,
                            ),
                            child: GestureDetector(
                              onTap: () {},
                              child: Container(
                                height: 200,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: Colors.grey[300],
                                ),
                                child: Center(
                                  child: Text(
                                    'Tap to upload image',
                                    style: TextStyle(color: Colors.grey[700]),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),

                        Positioned(
                          top: 350,
                          left: 0,
                          right: 0,
                          child: Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 40,
                                  vertical: 10,
                                ),
                                child: TextField(
                                  decoration: InputDecoration(
                                    labelText: 'Name',
                                    filled: true,
                                    fillColor: Color.fromARGB(
                                      179,
                                      224,
                                      207,
                                      207,
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 40,
                                  vertical: 10,
                                ),
                                child: TextField(
                                  decoration: InputDecoration(
                                    labelText: 'Email',
                                    filled: true,
                                    fillColor: Color.fromARGB(
                                      179,
                                      224,
                                      207,
                                      207,
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                  ),
                                ),
                              ),

                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 40,
                                  vertical: 10,
                                ),
                                child: TextField(
                                  obscureText: true,
                                  decoration: InputDecoration(
                                    labelText: 'Password',
                                    prefixIcon: Icon(Icons.lock),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(30),
                                      borderSide: BorderSide.none,
                                    ),
                                    filled: true,
                                    fillColor: Color.fromARGB(
                                      179,
                                      224,
                                      207,
                                      207,
                                    ),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 40,
                                  vertical: 10,
                                ),
                                child: TextField(
                                  obscureText: true,
                                  decoration: InputDecoration(
                                    labelText: 'Verify Password',
                                    prefixIcon: Icon(Icons.lock_outline),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(30),
                                      borderSide: BorderSide.none,
                                    ),
                                    filled: true,
                                    fillColor: Color.fromARGB(
                                      179,
                                      224,
                                      207,
                                      207,
                                    ),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 40,
                                  vertical: 20,
                                ),
                                child: ElevatedButton(
                                  onPressed: () {},
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Color.fromARGB(
                                      255,
                                      180,
                                      180,
                                      180,
                                    ),
                                    padding: EdgeInsets.symmetric(
                                      vertical: 14,
                                      horizontal: 20,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                  ),
                                  child: Text(
                                    'Create Account',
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
