import 'package:flutter/material.dart';

class ActivityItem {
  final String title;
  final String subtitle;
  final IconData icon;

  ActivityItem({required this.title, required this.subtitle, required this.icon});
}

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  // TODO: replace all of this with real counts from your backend/Firestore
  final int _totalUsers = 128;
  final int _totalBarbers = 24;
  final int _totalBookings = 342;
  final int _pendingApprovals = 3;

  final List<ActivityItem> _recentActivity = [
    ActivityItem(
      title: 'New barber signup',
      subtitle: 'Karim Cuts requested approval',
      icon: Icons.person_add,
    ),
    ActivityItem(
      title: 'Booking completed',
      subtitle: 'Omar A. finished appointment with Yassine Barber',
      icon: Icons.check_circle_outline,
    ),
    ActivityItem(
      title: 'Booking cancelled',
      subtitle: 'Hamza K. cancelled a shave appointment',
      icon: Icons.cancel_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Admin Dashboard')),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1.5,
            children: [
              _statCard('Users', '$_totalUsers', Icons.people, Colors.blue),
              _statCard('Barbers', '$_totalBarbers', Icons.content_cut, Colors.orange),
              _statCard('Bookings', '$_totalBookings', Icons.calendar_month, Colors.green),
              _statCard('Pending', '$_pendingApprovals', Icons.pending_actions, Colors.red),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Quick Actions',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {
                    // TODO: navigate to ManageUsersPage
                  },
                  icon: const Icon(Icons.manage_accounts),
                  label: const Text('Manage Users'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {
                    // TODO: navigate to ApproveBarbersPage
                  },
                  icon: const Icon(Icons.verified_user),
                  label: const Text('Approve Barbers'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Text(
            'Recent Activity',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          ..._recentActivity.map(
            (a) => Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: Icon(a.icon),
                title: Text(a.title),
                subtitle: Text(a.subtitle),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _statCard(String label, String value, IconData icon, Color color) {
    return Card(
      color: color.withOpacity(0.1),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 6),
            Text(value,
                style: TextStyle(
                    fontSize: 22, fontWeight: FontWeight.bold, color: color)),
            Text(label, style: const TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}