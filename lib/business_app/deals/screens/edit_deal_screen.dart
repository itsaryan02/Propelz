// lib/business_app/deals/screens/edit_deal_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:propelz/business_app/models/deal_model.dart';
import 'package:propelz/business_app/providers/deal_provider.dart';
import '../widgets/deal_form.dart';

class EditDealScreen extends StatelessWidget {
  final DealModel deal;

  const EditDealScreen({super.key, required this.deal});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Modify Active Target Vectors")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: DealForm(
          initialDeal: deal,
          onSaved: (formData) {
            final updatedDeal = deal.copyWith(
              dealTitle: formData['title'],
              businessName: formData['businessName'],
              description: formData['description'],
              category: formData['category'],
              foodType: formData['foodType'],
              discountPercentage: formData['discount'],
              originalPrice: formData['originalPrice'],
              offerPrice: formData['offerPrice'],
              distance: formData['distance'],
              city: formData['city'],
              pincode: formData['pincode'],
              coverImage: formData['coverImage'],
              isVeg: formData['foodType'] == 'Veg',
              isTrending: formData['isTrending'],
            );

            Provider.of<DealProvider>(
              context,
              listen: false,
            ).editDeal(updatedDeal);
            Navigator.pop(context);
          },
        ),
      ),
    );
  }
}
