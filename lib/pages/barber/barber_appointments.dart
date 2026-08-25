import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class BarberAppointmentModel {
  final String id;
  final String clientName;
  final String serviceName;
  final DateTime dateTime;
  String status; // 'pending', 'confirmed', 'completed', 'declined'

  BarberAppointmentModel({
    required this.id,
    required this.clientName,
    required this.serviceName,
    required this.dateTime,
    required this.status,
  });
}

class BarberAppointmentPage extends StatefulWidget {
  const BarberAppointmentPage({super.key});

  @override
  State<BarberAppointmentPage> createState() => _BarberAppointmentPageState();
}

class _BarberAppointmentPageState extends State<BarberAppointmentPage> {
  DateTime _selectedDate = DateTime.now();

  // TODO: replace with real data from your service/Firestore
  final List<BarberAppointmentModel> _appointments = [
    BarberAppointmentModel(
      id: '1',
      clientName: 'Omar A.',
      serviceName: 'Haircut',
      dateTime: DateTime.now().add(const Duration(hours: 1)),
      status: 'pending',
    ),
    BarberAppointmentModel(
      id: '2',
      clientName: 'Yassine N.',
      serviceName: 'Beard Trim',
      dateTime: DateTime.now().add(const Duration(hours: 3)),
      status: 'confirmed',
    ),
    BarberAppointmentModel(
      id: '3',
      clientName: 'Hamza K.',
      serviceName: 'Shave',
      dateTime: DateTime.now().add(const Duration(days: 1)),
      status: 'confirmed',
    ),
  ];

  List<BarberAppointmentModel> get _filtered => _appointments
      .where((a) => _isSameDay(a.dateTime, _selectedDate))
      .toList()
    ..sort((a, b) => a.dateTime.compareTo(b.dateTime));

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now().subtract(const Duration(days: 30)),
      lastDate: DateTime.now().add(const Duration(days: 90)),
    );
    if (picked != null) setState(() => _selectedDate = picked);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Appointments'),
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_month),
            onPressed: _pickDate,
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.chevron_left),
                  onPressed: () => setState(() =>
                      _selectedDate = _selectedDate.subtract(const Duration(days: 1))),
                ),
                Text(
                  DateFormat('EEEE, MMM d').format(_selectedDate),
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                IconButton(
                  icon: const Icon(Icons.chevron_right),
                  onPressed: () => setState(() =>
                      _selectedDate = _selectedDate.add(const Duration(days: 1))),
                ),
              ],
            ),
          ),
          Expanded(
            child: _filtered.isEmpty
                ? const Center(child: Text('No appointments this day.'))
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    itemCount: _filtered.length,
                    itemBuilder: (context, index) {
                      final a = _filtered[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 10),
                        child: ListTile(
                          leading: CircleAvatar(child: Text(a.clientName[0])),
                          title: Text('${a.clientName} — ${a.serviceName}'),
                          subtitle: Text(DateFormat('HH:mm').format(a.dateTime)),
                          trailing: _trailing(a),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _trailing(BarberAppointmentModel a) {
    if (a.status == 'pending') {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: const Icon(Icons.check_circle, color: Colors.green),
            onPressed: () => setState(() => a.status = 'confirmed'),
          ),
          IconButton(
            icon: const Icon(Icons.cancel, color: Colors.red),
            onPressed: () => setState(() => a.status = 'declined'),
          ),
        ],
      );
    }
    return Chip(label: Text(a.status));
  }
} 