import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../onboarding/providers/auth_provider.dart';
import '../../../routes/route_names.dart';

class PreferencesScreen extends StatefulWidget {
  const PreferencesScreen({super.key});

  @override
  State<PreferencesScreen> createState() => _PreferencesScreenState();
}

class _PreferencesScreenState extends State<PreferencesScreen> {
  final List<String> _allCategories = const [
    'Food & Dining',
    'Fashion & Apparel',
    'Cars & Automotive',
    'Electronics & Gadgets',
    'Beauty & Wellness',
    'Entertainment',
  ];

  final Set<String> _selected = {};
  double _radius = 5.0;

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    if (_selected.isEmpty && auth.preferredCategories.isNotEmpty) {
      _selected.addAll(auth.preferredCategories);
      _radius = auth.preferredRadiusKm;
    }

    return Scaffold(
      backgroundColor: const Color(0xffF5F7FA),
      appBar: AppBar(
        title: const Text('Preferences'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Personalise your feed",
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6),
              Text(
                "Pick at least 1 category and set your discovery radius (US-03).",
                style: TextStyle(color: Colors.grey.shade700),
              ),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 14,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: _allCategories.map((c) {
                    final selected = _selected.contains(c);
                    return FilterChip(
                      selected: selected,
                      label: Text(c),
                      onSelected: (v) {
                        setState(() {
                          if (v) {
                            _selected.add(c);
                          } else {
                            _selected.remove(c);
                          }
                        });
                      },
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 14,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Text(
                          "Discovery radius",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const Spacer(),
                        Text("${_radius.toStringAsFixed(0)} km"),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Slider(
                      value: _radius,
                      min: 2,
                      max: 20,
                      divisions: 9,
                      label: "${_radius.toStringAsFixed(0)} km",
                      onChanged: (v) => setState(() => _radius = v),
                    ),
                    Wrap(
                      spacing: 8,
                      children: [2, 5, 10, 20].map((v) {
                        final selected = _radius.round() == v;
                        return ChoiceChip(
                          label: Text("$v km"),
                          selected: selected,
                          onSelected: (_) => setState(() => _radius = v.toDouble()),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: () {
                    if (_selected.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Select at least 1 category")),
                      );
                      return;
                    }
                    context.read<AuthProvider>().savePreferences(
                          categories: _selected.toList(),
                          radiusKm: _radius,
                        );
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      RouteNames.customerShell,
                      (route) => false,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: const Text(
                    "Continue",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
