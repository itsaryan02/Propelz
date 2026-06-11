// lib/business_app/deals/screens/create_deal_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:propelz/business_app/models/deal_model.dart';
import 'package:propelz/business_app/providers/deal_provider.dart';
import '../widgets/deal_form.dart';

class CreateDealScreen extends StatelessWidget {
  const CreateDealScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("New Dynamic Campaign Portal")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: DealForm(
          onSaved: (formData) {
            final uniqueId = "deal_${DateTime.now().millisecondsSinceEpoch}";

            final newDeal = DealModel(
              dealId: uniqueId,
              dealTitle: formData['title'],
              businessName: formData['businessName'],
              description: formData['description'],
              category: formData['category'],
              foodType: formData['foodType'],
              discountPercentage: formData['discount'],
              originalPrice: formData['originalPrice'],
              offerPrice: formData['offerPrice'],
              startDate: DateTime.now(),
              endDate: DateTime.now().add(const Duration(days: 5)),
              distance: formData['distance'],
              city: formData['city'],
              pincode: formData['pincode'],
              coverImage: formData['coverImage'],
              galleryImages: [],
              isVeg: formData['foodType'] == 'Veg',
              isTrending: formData['isTrending'],
              availableStock: 25,
              createdAt: DateTime.now(),
            );

            Provider.of<DealProvider>(context, listen: false).addDeal(newDeal);

            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(
                  "Deal broadcasted live! Switching runtime variables context.",
                ),
                backgroundColor: Colors.green,
              ),
            );
            Navigator.pop(context);
          },
        ),
      ),
    );
  }
}
