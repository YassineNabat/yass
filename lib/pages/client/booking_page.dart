import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ServiceOption {
  final String name;
  final int durationMinutes;
  final double price;

  ServiceOption({required this.name, required this.durationMinutes, required this.price});
}

class BookingPage extends StatefulWidget {
  final String barberName;
  // TODO: pass in the real barber id from your BarberModel when navigating here

  const BookingPage({super.key, required this.barberName});

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  // TODO: replace with real services fetched for this barber
  final List<ServiceOption> _services = [
    ServiceOption(name: 'Haircut', durationMinutes: 30, price: 60),
    ServiceOption(name: 'Beard Trim', durationMinutes: 15, price: 30),
    ServiceOption(name: 'Haircut + Beard', durationMinutes: 45, price: 80),
    ServiceOption(name: 'Shave', durationMinutes: 20, price: 40),
  ];

  ServiceOption? _selectedService;
  DateTime _selectedDate = DateTime.now();
  String? _selectedTime;

  // TODO: replace with real available slots fetched for the chosen date
  final List<String> _availableSlots = [
    '09:00', '09:30', '10:00', '11:00', '13:00', '14:30', '16:00', '17:30'
  ];

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 60)),
    );
    if (picked != null) setState(() => _selectedDate = picked);
  }

  bool get _canConfirm => _selectedService != null && _selectedTime != null;

  void _confirmBooking() {
    // TODO: send booking to your backend/Firestore here
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Booking Confirmed'),
        content: Text(
          '${_selectedService!.name} with ${widget.barberName}\n'
          '${DateFormat('EEEE, MMM d').format(_selectedDate)} at $_selectedTime',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // close dialog
              Navigator.pop(context); // go back to previous page
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Book with ${widget.barberName}')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Select a service', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          ..._services.map(
            (s) => Card(
              color: _selectedService == s ? Colors.blue.shade50 : null,
              child: ListTile(
                title: Text(s.name),
                subtitle: Text('${s.durationMinutes} min'),
                trailing: Text('${s.price.toStringAsFixed(0)} MAD'),
                selected: _selectedService == s,
                onTap: () => setState(() => _selectedService = s),
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Text('Select a date', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: _pickDate,
            icon: const Icon(Icons.calendar_today),
            label: Text(DateFormat('EEEE, MMM d, yyyy').format(_selectedDate)),
          ),
          const SizedBox(height: 20),
          const Text('Select a time', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _availableSlots.map((slot) {
              final isSelected = _selectedTime == slot;
              return ChoiceChip(
                label: Text(slot),
                selected: isSelected,
                onSelected: (_) => setState(() => _selectedTime = slot),
              );
            }).toList(),
          ),
          const SizedBox(height: 30),
          ElevatedButton(
            onPressed: _canConfirm ? _confirmBooking : null,
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            child: const Text('Confirm Booking'),
          ),
        ],
      ),
    );
  }
}