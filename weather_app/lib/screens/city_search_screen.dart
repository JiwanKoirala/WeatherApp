import 'package:flutter/material.dart';

import '../utilities/constants.dart';

class CitySearchScreen extends StatefulWidget {
  const CitySearchScreen({super.key});

  @override
  State<CitySearchScreen> createState() => _CitySearchScreenState();
}

class _CitySearchScreenState extends State<CitySearchScreen> {
  final _cityController = TextEditingController();

  @override
  void dispose() {
    _cityController.dispose();
    super.dispose();
  }

  void _submit() {
    final city = _cityController.text.trim();
    if (city.isEmpty) return;
    Navigator.pop(context, city);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search for a city')),
      body: ListView(
        padding: const EdgeInsets.all(kScreenPadding),
        children: [
          TextField(
            controller: _cityController,
            autofocus: true,
            textInputAction: TextInputAction.search,
            decoration: const InputDecoration(
              labelText: 'City',
              hintText: 'Busan or Hanoi,VN',
            ),
            onSubmitted: (_) => _submit(),
          ),
          const SizedBox(height: kGap),
          FilledButton(onPressed: _submit, child: const Text('Get weather')),
        ],
      ),
    );
  }
}
