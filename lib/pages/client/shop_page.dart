import 'package:flutter/material.dart';

class BarberInfo {
  final String name;
  final String specialty;
  final double rating;
  final bool isAvailable;

  BarberInfo({
    required this.name,
    required this.specialty,
    required this.rating,
    required this.isAvailable,
  });
}

class ShopPage extends StatefulWidget {
  const ShopPage({super.key});

  @override
  State<ShopPage> createState() => _ShopPageState();
}

class _ShopPageState extends State<ShopPage> {
  String _searchQuery = '';
  String _selectedCategory = 'All';

  final List<String> _categories = ['All', 'Haircut', 'Beard', 'Shave', 'Coloring'];

  // TODO: replace with real data from your service/Firestore
  final List<BarberInfo> _barbers = [
    BarberInfo(name: 'Yassine Barber', specialty: 'Haircut, Beard', rating: 4.8, isAvailable: true),
    BarberInfo(name: 'Karim Cuts', specialty: 'Haircut, Coloring', rating: 4.5, isAvailable: true),
    BarberInfo(name: 'Salon Atlas', specialty: 'Shave, Beard', rating: 4.2, isAvailable: false),
    BarberInfo(name: 'Hamza Style', specialty: 'Haircut', rating: 4.9, isAvailable: true),
  ];

  List<BarberInfo> get _filtered {
    return _barbers.where((b) {
      final matchesSearch =
          b.name.toLowerCase().contains(_searchQuery.toLowerCase());
      final matchesCategory = _selectedCategory == 'All' ||
          b.specialty.toLowerCase().contains(_selectedCategory.toLowerCase());
      return matchesSearch && matchesCategory;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Shops & Barbers')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search barbers...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                isDense: true,
              ),
              onChanged: (value) => setState(() => _searchQuery = value),
            ),
          ),
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: _categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final category = _categories[index];
                final isSelected = _selectedCategory == category;
                return ChoiceChip(
                  label: Text(category),
                  selected: isSelected,
                  onSelected: (_) => setState(() => _selectedCategory = category),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: _filtered.isEmpty
                ? const Center(child: Text('No barbers found.'))
                : ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: _filtered.length,
                    itemBuilder: (context, index) {
                      final b = _filtered[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 10),
                        child: ListTile(
                          leading: CircleAvatar(
                            radius: 26,
                            child: Text(b.name[0]),
                          ),
                          title: Text(b.name),
                          subtitle: Text(b.specialty),
                          trailing: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Row(
                                children: [
                                  const Icon(Icons.star, color: Colors.amber, size: 16),
                                  Text(' ${b.rating}'),
                                ],
                              ),
                              Text(
                                b.isAvailable ? 'Available' : 'Busy',
                                style: TextStyle(
                                  color: b.isAvailable ? Colors.green : Colors.grey,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                          onTap: () {
                            // TODO: navigate to BookingPage(barberName: b.name)
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}