import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// Simple placeholder model — replace with your real AppointmentModel
/// (import from lib/models/appointment_model.dart instead of this).
class AppointmentItem {
  final String id;
  final String barberName;
  final String serviceName;
  final DateTime dateTime;
  final String status; // 'upcoming', 'completed', 'cancelled'

  AppointmentItem({
    required this.id,
    required this.barberName,
    required this.serviceName,
    required this.dateTime,
    required this.status,
  });
}

class ClientDashboard extends StatefulWidget {
  const ClientDashboard({super.key});

  @override
  State<ClientDashboard> createState() => _ClientDashboardState();
}

class _ClientDashboardState extends State<ClientDashboard> {
  // TODO: replace with real data fetched from your service/Firestore
  final List<AppointmentItem> _appointments = [
    AppointmentItem(
      id: '1',
      barberName: 'Yassine Barber',
      serviceName: 'Haircut + Beard',
      dateTime: DateTime.now().add(const Duration(days: 1)),
      status: 'upcoming',
    ),
    AppointmentItem(
      id: '2',
      barberName: 'Karim Cuts',
      serviceName: 'Haircut',
      dateTime: DateTime.now().subtract(const Duration(days: 5)),
      status: 'completed',
    ),
    AppointmentItem(
      id: '3',
      barberName: 'Salon Atlas',
      serviceName: 'Shave',
      dateTime: DateTime.now().subtract(const Duration(days: 2)),
      status: 'cancelled',
    ),
  ];

  List<AppointmentItem> _filter(String status) =>
      _appointments.where((a) => a.status == status).toList();

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('My Bookings'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Upcoming'),
              Tab(text: 'Completed'),
              Tab(text: 'Cancelled'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildList(_filter('upcoming'), canCancel: true),
            _buildList(_filter('completed'), canCancel: false),
            _buildList(_filter('cancelled'), canCancel: false),
          ],
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () {
            // TODO: Navigator.push to BookAppointmentPage
          },
          icon: const Icon(Icons.add),
          label: const Text('New Booking'),
        ),
      ),
    );
  }

  Widget _buildList(List<AppointmentItem> items, {required bool canCancel}) {
    if (items.isEmpty) {
      return const Center(child: Text('No appointments here.'));
    }
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final a = items[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 10),
          child: ListTile(
            leading: const CircleAvatar(child: Icon(Icons.content_cut)),
            title: Text(a.serviceName),
            subtitle: Text(
              '${a.barberName}\n${_formatDate(a.dateTime)}',
            ),
            isThreeLine: true,
            trailing: canCancel
                ? IconButton(
                    icon: const Icon(Icons.cancel_outlined, color: Colors.red),
                    onPressed: () => _cancelAppointment(a),
                  )
                : null,
          ),
        );
      },
    );
  }

  void _cancelAppointment(AppointmentItem a) {
    setState(() {
      final index = _appointments.indexWhere((x) => x.id == a.id);
      _appointments[index] = AppointmentItem(
        id: a.id,
        barberName: a.barberName,
        serviceName: a.serviceName,
        dateTime: a.dateTime,
        status: 'cancelled',
      );
    });
    // TODO: also update this in your backend/Firestore
  }

  String _formatDate(DateTime d) {
    return '${d.day}/${d.month}/${d.year} - ${d.hour}:${d.minute.toString().padLeft(2, '0')}';
  }
}