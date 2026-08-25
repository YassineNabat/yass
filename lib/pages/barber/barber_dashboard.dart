import 'package:flutter/material.dart';

class BarberAppointment {
  final String id;
  final String clientName;
  final String serviceName;
  final DateTime dateTime;
  String status; // 'pending', 'confirmed', 'completed', 'declined'

  BarberAppointment({
    required this.id,
    required this.clientName,
    required this.serviceName,
    required this.dateTime,
    required this.status,
  });
}

class BarberDashboard extends StatefulWidget {
  const BarberDashboard({super.key});

  @override
  State<BarberDashboard> createState() => _BarberDashboardState();
}

class _BarberDashboardState extends State<BarberDashboard> {
  bool _isAvailable = true;

  // TODO: replace with real data from your service/Firestore
  final List<BarberAppointment> _appointments = [
    BarberAppointment(
      id: '1',
      clientName: 'Omar A.',
      serviceName: 'Haircut',
      dateTime: DateTime.now().add(const Duration(hours: 2)),
      status: 'pending',
    ),
    BarberAppointment(
      id: '2',
      clientName: 'Yassine N.',
      serviceName: 'Beard Trim',
      dateTime: DateTime.now().add(const Duration(hours: 4)),
      status: 'confirmed',
    ),
    BarberAppointment(
      id: '3',
      clientName: 'Hamza K.',
      serviceName: 'Shave',
      dateTime: DateTime.now().subtract(const Duration(hours: 3)),
      status: 'completed',
    ),
  ];

  int get _todayCount => _appointments
      .where((a) => _isSameDay(a.dateTime, DateTime.now()))
      .length;

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Barber Dashboard'),
        actions: [
          Row(
            children: [
              Text(_isAvailable ? 'Available' : 'Unavailable'),
              Switch(
                value: _isAvailable,
                onChanged: (v) => setState(() => _isAvailable = v),
              ),
            ],
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          _buildStatsRow(),
          const SizedBox(height: 16),
          const Text(
            'Appointments',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          ..._appointments.map(_buildAppointmentTile),
        ],
      ),
    );
  }

  Widget _buildStatsRow() {
    return Row(
      children: [
        Expanded(child: _statCard('Today', '$_todayCount', Icons.today)),
        const SizedBox(width: 10),
        Expanded(
          child: _statCard(
            'Pending',
            '${_appointments.where((a) => a.status == 'pending').length}',
            Icons.hourglass_empty,
          ),
        ),
      ],
    );
  }

  Widget _statCard(String label, String value, IconData icon) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, size: 28),
            const SizedBox(height: 6),
            Text(value,
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            Text(label, style: const TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }

  Widget _buildAppointmentTile(BarberAppointment a) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: CircleAvatar(child: Text(a.clientName[0])),
        title: Text('${a.clientName} — ${a.serviceName}'),
        subtitle: Text(_formatDate(a.dateTime)),
        trailing: _trailingForStatus(a),
      ),
    );
  }

  Widget _trailingForStatus(BarberAppointment a) {
    switch (a.status) {
      case 'pending':
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.check_circle, color: Colors.green),
              onPressed: () => _updateStatus(a, 'confirmed'),
            ),
            IconButton(
              icon: const Icon(Icons.cancel, color: Colors.red),
              onPressed: () => _updateStatus(a, 'declined'),
            ),
          ],
        );
      case 'confirmed':
        return const Chip(label: Text('Confirmed'));
      case 'completed':
        return const Chip(label: Text('Completed'));
      case 'declined':
        return const Chip(label: Text('Declined'));
      default:
        return const SizedBox.shrink();
    }
  }

  void _updateStatus(BarberAppointment a, String status) {
    setState(() => a.status = status);
    // TODO: push this update to your backend/Firestore
  }

  String _formatDate(DateTime d) {
    return '${d.day}/${d.month}/${d.year} - ${d.hour}:${d.minute.toString().padLeft(2, '0')}';
  }
}