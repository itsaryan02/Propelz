// lib/business_app/deals/widgets/deal_form.dart

import 'package:flutter/material.dart';
import 'package:propelz/business_app/models/deal_model.dart';
import './media_upload_widget.dart';
import './radius_selector.dart';

class DealForm extends StatefulWidget {
  final DealModel? initialDeal;
  final Function(Map<String, dynamic> formData) onSaved;

  const DealForm({super.key, this.initialDeal, required this.onSaved});

  @override
  State<DealForm> createState() => _DealFormState();
}

class _DealFormState extends State<DealForm> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _titleCtrl;
  late TextEditingController _descCtrl;
  late TextEditingController _bizCtrl;
  late TextEditingController _discountCtrl;
  late TextEditingController _originalPriceCtrl;
  late TextEditingController _offerPriceCtrl;
  late TextEditingController _cityCtrl;
  late TextEditingController _pincodeCtrl;

  String _category = 'Food & Dining';
  String _foodType = 'Veg';
  bool _isTrending = false;
  double _distanceRadius = 2.0;
  String _mockedImageUrl = '';

  final List<String> _categories = [
    'Food & Dining',
    'Cars & Automotive',
    'Fashion & Apparel',
    'Electronics & Gadgets',
  ];

  @override
  void initState() {
    super.initState();
    final d = widget.initialDeal;
    _titleCtrl = TextEditingController(text: d?.dealTitle ?? '');
    _descCtrl = TextEditingController(text: d?.description ?? '');
    _bizCtrl = TextEditingController(text: d?.businessName ?? '');
    _discountCtrl = TextEditingController(
      text: d?.discountPercentage != null
          ? d!.discountPercentage.toInt().toString()
          : '',
    );
    _originalPriceCtrl = TextEditingController(
      text: d?.originalPrice != null ? d!.originalPrice.toInt().toString() : '',
    );
    _offerPriceCtrl = TextEditingController(
      text: d?.offerPrice != null ? d!.offerPrice.toInt().toString() : '',
    );
    _cityCtrl = TextEditingController(text: d?.city ?? 'Mumbai');
    _pincodeCtrl = TextEditingController(text: d?.pincode ?? '400001');

    if (d != null) {
      _category = d.category;
      _foodType = d.foodType;
      _isTrending = d.isTrending;
      _distanceRadius = d.distance;
      _mockedImageUrl = d.coverImage;
    }
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    _bizCtrl.dispose();
    _discountCtrl.dispose();
    _originalPriceCtrl.dispose();
    _offerPriceCtrl.dispose();
    _cityCtrl.dispose();
    _pincodeCtrl.dispose();
    super.dispose();
  }

  void _calculateAutoDiscount() {
    double orig = double.tryParse(_originalPriceCtrl.text) ?? 0;
    double offr = double.tryParse(_offerPriceCtrl.text) ?? 0;
    if (orig > 0 && offr > 0 && offr < orig) {
      double calculated = ((orig - offr) / orig) * 100;
      _discountCtrl.text = calculated.toStringAsFixed(0);
    }
  }

  void _submitData() {
    if (!_formKey.currentState!.validate()) return;

    if (_mockedImageUrl.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Validation Error: Please select an asset matrix mock header image.",
          ),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    widget.onSaved({
      'title': _titleCtrl.text,
      'description': _descCtrl.text,
      'businessName': _bizCtrl.text,
      'discount': double.tryParse(_discountCtrl.text) ?? 0.0,
      'originalPrice': double.tryParse(_originalPriceCtrl.text) ?? 0.0,
      'offerPrice': double.tryParse(_offerPriceCtrl.text) ?? 0.0,
      'category': _category,
      'foodType': _foodType,
      'isTrending': _isTrending,
      'distance': _distanceRadius,
      'coverImage': _mockedImageUrl,
      'city': _cityCtrl.text,
      'pincode': _pincodeCtrl.text,
    });
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MediaUploadWidget(
            initialImageUrl: _mockedImageUrl,
            onImageSelected: (url) => setState(() => _mockedImageUrl = url),
          ),
          const SizedBox(height: 20),

          _buildTextField(
            "Deal Campaign Title",
            _titleCtrl,
            "Enter catchy title e.g. 50% Off Total Menu",
          ),
          _buildTextField(
            "Business Outlet Name",
            _bizCtrl,
            "Enter standard trading brand name",
          ),
          _buildTextField(
            "Detailed Content Specifications",
            _descCtrl,
            "Write an explanatory description",
            lines: 3,
          ),

          Row(
            children: [
              Expanded(
                child: _buildTextField(
                  "Base Price (₹)",
                  _originalPriceCtrl,
                  "0.0",
                  isNum: true,
                  onChanged: (_) => _calculateAutoDiscount(),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildTextField(
                  "Deal Price (₹)",
                  _offerPriceCtrl,
                  "0.0",
                  isNum: true,
                  onChanged: (_) => _calculateAutoDiscount(),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildTextField(
                  "Discount (%)",
                  _discountCtrl,
                  "Auto",
                  isNum: true,
                ),
              ),
            ],
          ),

          DropdownButtonFormField<String>(
            initialValue: _category,
            decoration: const InputDecoration(
              labelText: "App View Matrix Category",
              border: OutlineInputBorder(),
            ),
            items: _categories
                .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                .toList(),
            onChanged: (val) => setState(() => _category = val!),
          ),
          const SizedBox(height: 16),

          Row(
            children: [
              const Text(
                "Dietary Type Alignment:  ",
                style: TextStyle(fontWeight: FontWeight.w500),
              ),
              // FIXED: Swapped individual raw Radio selectors for modern deprecation-free RadioMenuButtons
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: ['Veg', 'Non-Veg', 'N/A']
                      .map(
                        (type) => RadioMenuButton<String>(
                          value: type,
                          groupValue: _foodType,
                          onChanged: (v) {
                            setState(() {
                              _foodType = v!;
                            });
                          },
                          child: Text(type),
                        ),
                      )
                      .toList(),
                ),
              ),
            ],
          ),

          SwitchListTile(
            title: const Text("Elevate to Trending Allocation Matrix"),
            subtitle: const Text(
              "Pushes deal item directly to the top premium dynamic banner sections",
            ),
            value: _isTrending,
            onChanged: (val) => setState(() => _isTrending = val),
          ),

          RadiusSelector(
            currentValue: _distanceRadius,
            onChanged: (val) => setState(() => _distanceRadius = val),
          ),
          const SizedBox(height: 16),

          Row(
            children: [
              Expanded(
                child: _buildTextField("Target City", _cityCtrl, "City"),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildTextField(
                  "Pincode Validation",
                  _pincodeCtrl,
                  "Pincode",
                  isNum: true,
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),

          Container(
            width: double.infinity,
            height: 54,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Colors.deepPurple, Colors.purpleAccent],
              ),
              borderRadius: BorderRadius.circular(14),
            ),
            child: ElevatedButton(
              onPressed: _submitData,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                shadowColor: Colors.transparent,
              ),
              child: const Text(
                "Publish Parameters Globally",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(
    String label,
    TextEditingController ctrl,
    String hint, {
    int lines = 1,
    bool isNum = false,
    Function(String)? onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: TextFormField(
        controller: ctrl,
        maxLines: lines,
        keyboardType: isNum ? TextInputType.number : TextInputType.text,
        onChanged: onChanged,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          border: const OutlineInputBorder(),
          alignLabelWithHint: true,
        ),
        validator: (value) {
          if (value == null || value.trim().isEmpty) {
            return "Field mandatory";
          }
          if (isNum && double.tryParse(value) == null) {
            return "Enter valid number tracking matrices";
          }
          if (label.contains("Deal Price")) {
            double orig = double.tryParse(_originalPriceCtrl.text) ?? 0;
            double offr = double.tryParse(value) ?? 0;
            if (offr >= orig) {
              return "Must be lower than base price";
            }
          }
          return null;
        },
      ),
    );
  }
}
