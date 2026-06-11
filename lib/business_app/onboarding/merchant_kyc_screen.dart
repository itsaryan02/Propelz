import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../routes/route_names.dart';
import '../../onboarding/providers/auth_provider.dart';

class MerchantKycScreen extends StatefulWidget {
  const MerchantKycScreen({super.key});

  @override
  State<MerchantKycScreen> createState() => _MerchantKycScreenState();
}

class _MerchantKycScreenState extends State<MerchantKycScreen> {
  int _step = 0;

  // Step 1: Business profile
  final _businessNameCtrl = TextEditingController();
  final _businessPhoneCtrl = TextEditingController();
  final _businessCityCtrl = TextEditingController(text: "Mumbai");

  // Step 2: PAN/GST
  final _panCtrl = TextEditingController();
  final _gstCtrl = TextEditingController();
  bool _hasGst = false;

  @override
  void dispose() {
    _businessNameCtrl.dispose();
    _businessPhoneCtrl.dispose();
    _businessCityCtrl.dispose();
    _panCtrl.dispose();
    _gstCtrl.dispose();
    super.dispose();
  }

  bool _validPan(String v) => RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]{1}$').hasMatch(v);
  bool _validGstin(String v) => RegExp(r'^[0-9A-Z]{15}$').hasMatch(v);

  void _next() {
    if (_step == 0) {
      if (_businessNameCtrl.text.trim().isEmpty) {
        _toast("Enter business name");
        return;
      }
      if (!RegExp(r'^[0-9]{10}$').hasMatch(_businessPhoneCtrl.text.trim())) {
        _toast("Enter a valid 10-digit phone");
        return;
      }
    }
    if (_step == 1) {
      if (!_validPan(_panCtrl.text.trim().toUpperCase())) {
        _toast("Enter valid PAN (e.g. ABCDE1234F)");
        return;
      }
      if (_hasGst && !_validGstin(_gstCtrl.text.trim().toUpperCase())) {
        _toast("Enter valid GSTIN (15 chars)");
        return;
      }
    }

    setState(() {
      _step = (_step + 1).clamp(0, 2);
    });
  }

  void _back() => setState(() => _step = (_step - 1).clamp(0, 2));

  void _complete() {
    // Step 3: DigiLocker is mocked here (no real redirect)
    final auth = context.read<AuthProvider>();
    auth.setMerchantKycCompleted(true);
    Navigator.pushReplacementNamed(context, RouteNames.merchantPlans);
  }

  void _toast(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FA),
      appBar: AppBar(
        title: const Text("Merchant Verification"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _StepperHeader(step: _step),
              const SizedBox(height: 12),
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  child: _step == 0
                      ? _BusinessProfileStep(
                          businessNameCtrl: _businessNameCtrl,
                          businessPhoneCtrl: _businessPhoneCtrl,
                          businessCityCtrl: _businessCityCtrl,
                        )
                      : _step == 1
                          ? _PanGstStep(
                              panCtrl: _panCtrl,
                              gstCtrl: _gstCtrl,
                              hasGst: _hasGst,
                              onToggleGst: (v) => setState(() => _hasGst = v),
                            )
                          : const _DigiLockerStep(),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  if (_step > 0)
                    Expanded(
                      child: OutlinedButton(
                        onPressed: _back,
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                        child: const Text("Back"),
                      ),
                    ),
                  if (_step > 0) const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _step < 2 ? _next : _complete,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      ),
                      child: Text(_step < 2 ? "Continue" : "Finish verification"),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StepperHeader extends StatelessWidget {
  final int step;
  const _StepperHeader({required this.step});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
      child: Row(
        children: [
          _Dot(active: step >= 0, label: "Profile"),
          const Expanded(child: Divider()),
          _Dot(active: step >= 1, label: "PAN/GST"),
          const Expanded(child: Divider()),
          _Dot(active: step >= 2, label: "Aadhar"),
        ],
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  final bool active;
  final String label;
  const _Dot({required this.active, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            color: active ? Colors.deepPurple : const Color(0xffE9ECEF),
            shape: BoxShape.circle,
          ),
          child: active ? const Icon(Icons.check, color: Colors.white, size: 18) : null,
        ),
        const SizedBox(height: 6),
        Text(label, style: TextStyle(fontSize: 12, color: Colors.grey.shade700)),
      ],
    );
  }
}

class _BusinessProfileStep extends StatelessWidget {
  final TextEditingController businessNameCtrl;
  final TextEditingController businessPhoneCtrl;
  final TextEditingController businessCityCtrl;
  const _BusinessProfileStep({
    required this.businessNameCtrl,
    required this.businessPhoneCtrl,
    required this.businessCityCtrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      key: const ValueKey("step1"),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Business profile",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 8),
          Text("Step 1 of 3 • Required before you can publish deals.", style: TextStyle(color: Colors.grey.shade700)),
          const SizedBox(height: 16),
          TextField(
            controller: businessNameCtrl,
            decoration: const InputDecoration(labelText: "Business name", border: OutlineInputBorder()),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: businessPhoneCtrl,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(labelText: "Business phone", border: OutlineInputBorder()),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: businessCityCtrl,
            decoration: const InputDecoration(labelText: "City", border: OutlineInputBorder()),
          ),
        ],
      ),
    );
  }
}

class _PanGstStep extends StatelessWidget {
  final TextEditingController panCtrl;
  final TextEditingController gstCtrl;
  final bool hasGst;
  final ValueChanged<bool> onToggleGst;
  const _PanGstStep({
    required this.panCtrl,
    required this.gstCtrl,
    required this.hasGst,
    required this.onToggleGst,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      key: const ValueKey("step2"),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "PAN & GST",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 8),
          Text("Step 2 of 3 • PAN required. GST optional.", style: TextStyle(color: Colors.grey.shade700)),
          const SizedBox(height: 16),
          TextField(
            controller: panCtrl,
            textCapitalization: TextCapitalization.characters,
            decoration: const InputDecoration(labelText: "PAN (ABCDE1234F)", border: OutlineInputBorder()),
          ),
          const SizedBox(height: 12),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            value: hasGst,
            onChanged: onToggleGst,
            title: const Text("I have GSTIN"),
            subtitle: const Text("Enable if your business is registered for GST."),
          ),
          if (hasGst) ...[
            const SizedBox(height: 8),
            TextField(
              controller: gstCtrl,
              textCapitalization: TextCapitalization.characters,
              decoration: const InputDecoration(labelText: "GSTIN (15 chars)", border: OutlineInputBorder()),
            ),
          ],
        ],
      ),
    );
  }
}

class _DigiLockerStep extends StatelessWidget {
  const _DigiLockerStep();

  @override
  Widget build(BuildContext context) {
    return Container(
      key: const ValueKey("step3"),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Aadhar via DigiLocker",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 8),
          Text(
            "Step 3 of 3 • In production this redirects to DigiLocker OAuth. We do not store your Aadhar number.",
            style: TextStyle(color: Colors.grey.shade700),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xffF1F3F5),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Row(
              children: [
                Icon(Icons.verified_user_outlined),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    "Mock DigiLocker verification screen.\nTap “Finish verification” to continue.",
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

