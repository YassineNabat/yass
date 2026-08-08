import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const Color backgroundColor = Color(0xFF0F172A);
  static const Color cardColor = Color(0xFF172033);
  static const Color skyBlue = Color(0xFF87CEEB);
  static const Color secondaryText = Color(0xFF94A3B8);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,

      // =========================
      // APP BAR
      // =========================
      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,
        automaticallyImplyLeading: false,

        title: const Text(
          'HILALSHOP',
          style: TextStyle(
            color: skyBlue,
            fontSize: 22,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),

        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 18),
            child: CircleAvatar(
              radius: 21,
              backgroundColor: skyBlue.withOpacity(0.15),
              child: const Icon(
                Icons.person_outline,
                color: skyBlue,
              ),
            ),
          ),
        ],
      ),

      // =========================
      // BODY
      // =========================
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 30),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // =========================
              // GREETING
              // =========================
              const Text(
                'Good afternoon, Yassine 👋',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 6),

              const Text(
                'Ready for a fresh look?',
                style: TextStyle(
                  color: secondaryText,
                  fontSize: 15,
                ),
              ),

              const SizedBox(height: 25),

              // =========================
              // BOOK APPOINTMENT CARD
              // =========================
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),

                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),

                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFF1E3A4C),
                      Color(0xFF172033),
                    ],
                  ),

                  border: Border.all(
                    color: skyBlue.withOpacity(0.15),
                  ),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [

                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),

                          decoration: BoxDecoration(
                            color: skyBlue.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(12),
                          ),

                          child: const Icon(
                            Icons.content_cut,
                            color: skyBlue,
                            size: 22,
                          ),
                        ),

                        const SizedBox(width: 12),

                        const Text(
                          'YOUR NEXT APPOINTMENT',
                          style: TextStyle(
                            color: skyBlue,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 22),

                    const Text(
                      'Fade + Beard',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Row(
                      children: [
                        Icon(
                          Icons.calendar_today_outlined,
                          color: secondaryText,
                          size: 16,
                        ),

                        SizedBox(width: 7),

                        Text(
                          'Friday, August 14',
                          style: TextStyle(
                            color: secondaryText,
                            fontSize: 14,
                          ),
                        ),

                        SizedBox(width: 18),

                        Icon(
                          Icons.access_time,
                          color: secondaryText,
                          size: 16,
                        ),

                        SizedBox(width: 7),

                        Text(
                          '15:30',
                          style: TextStyle(
                            color: secondaryText,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 22),

                    SizedBox(
                      width: double.infinity,
                      height: 50,

                      child: ElevatedButton(
                        onPressed: () {
                          // Open appointment
                        },

                        style: ElevatedButton.styleFrom(
                          backgroundColor: skyBlue,
                          foregroundColor: backgroundColor,

                          elevation: 0,

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),

                        child: const Text(
                          'View Appointment',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // =========================
              // SERVICES TITLE
              // =========================
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [
                  const Text(
                    'Our Services',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  TextButton(
                    onPressed: () {},

                    child: const Text(
                      'See all',
                      style: TextStyle(
                        color: skyBlue,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // =========================
              // SERVICES
              // =========================
              Row(
                children: [

                  Expanded(
                    child: _serviceCard(
                      icon: Icons.content_cut,
                      title: 'Haircut',
                      price: '80 DH',
                    ),
                  ),

                  const SizedBox(width: 14),

                  Expanded(
                    child: _serviceCard(
                      icon: Icons.face,
                      title: 'Beard',
                      price: '50 DH',
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              Row(
                children: [

                  Expanded(
                    child: _serviceCard(
                      icon: Icons.style,
                      title: 'Hair + Beard',
                      price: '120 DH',
                    ),
                  ),

                  const SizedBox(width: 14),

                  Expanded(
                    child: _serviceCard(
                      icon: Icons.spa_outlined,
                      title: 'Premium',
                      price: '150 DH',
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 32),

              // =========================
              // POPULAR BARBERS
              // =========================
              const Text(
                'Popular Barbers',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 16),

              _barberCard(
                name: 'Mohamed',
                specialty: 'Fade Specialist',
                rating: '4.9',
              ),

              const SizedBox(height: 12),

              _barberCard(
                name: 'Ayoub',
                specialty: 'Classic Cuts',
                rating: '4.8',
              ),
            ],
          ),
        ),
      ),

      // =========================
      // BOTTOM NAVIGATION
      // =========================
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF111827),

          border: Border(
            top: BorderSide(
              color: Colors.white.withOpacity(0.05),
            ),
          ),
        ),

        child: BottomNavigationBar(
          backgroundColor: const Color(0xFF111827),

          selectedItemColor: skyBlue,
          unselectedItemColor: secondaryText,

          currentIndex: 0,

          type: BottomNavigationBarType.fixed,

          elevation: 0,

          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: 'Home',
            ),

            BottomNavigationBarItem(
              icon: Icon(Icons.calendar_today_outlined),
              activeIcon: Icon(Icons.calendar_today),
              label: 'Booking',
            ),

            BottomNavigationBarItem(
              icon: Icon(Icons.favorite_border),
              activeIcon: Icon(Icons.favorite),
              label: 'Favorites',
            ),

            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }

  // =====================================================
  // SERVICE CARD
  // =====================================================

  Widget _serviceCard({
    required IconData icon,
    required String title,
    required String price,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),

        border: Border.all(
          color: Colors.white.withOpacity(0.05),
        ),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          Container(
            padding: const EdgeInsets.all(11),

            decoration: BoxDecoration(
              color: skyBlue.withOpacity(0.10),
              borderRadius: BorderRadius.circular(12),
            ),

            child: Icon(
              icon,
              color: skyBlue,
              size: 23,
            ),
          ),

          const SizedBox(height: 16),

          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            price,
            style: const TextStyle(
              color: skyBlue,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // =====================================================
  // BARBER CARD
  // =====================================================

  Widget _barberCard({
    required String name,
    required String specialty,
    required String rating,
  }) {
    return Container(
      padding: const EdgeInsets.all(15),

      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(18),

        border: Border.all(
          color: Colors.white.withOpacity(0.05),
        ),
      ),

      child: Row(
        children: [

          CircleAvatar(
            radius: 28,
            backgroundColor: skyBlue.withOpacity(0.12),

            child: const Icon(
              Icons.person,
              color: skyBlue,
              size: 30,
            ),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  specialty,
                  style: const TextStyle(
                    color: secondaryText,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),

          Row(
            children: [
              const Icon(
                Icons.star,
                color: Color(0xFFFFC107),
                size: 18,
              ),

              const SizedBox(width: 4),

              Text(
                rating,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}