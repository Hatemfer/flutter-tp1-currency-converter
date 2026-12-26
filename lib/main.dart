import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TP1 App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.purple),
        useMaterial3: true,
      ),
      home: const CurrencyConverterPage(),
    );
  }
}

class CurrencyConverterPage extends StatefulWidget {
  const CurrencyConverterPage({super.key});

  @override
  State<CurrencyConverterPage> createState() => _CurrencyConverterPageState();
}

class _CurrencyConverterPageState extends State<CurrencyConverterPage> {
  final TextEditingController _montantController = TextEditingController();
  String _conversionType = 'euro_to_dinar';
  String _resultat = '';

  double _tauxChange = 3.4;
  bool _tauxEnDirect = false;

  @override
  void initState() {
    super.initState();
    _chargerTauxEnDirect();
  }

  Future<void> _chargerTauxEnDirect() async {
    try {
      final response = await http
          .get(Uri.parse('https://open.er-api.com/v6/latest/EUR'))
          .timeout(const Duration(seconds: 5));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final rates = data['rates'] as Map<String, dynamic>?;
        final tnd = (rates?['TND'] as num?)?.toDouble();

        if (tnd != null && mounted) {
          setState(() {
            _tauxChange = tnd;
            _tauxEnDirect = true;
          });
        }
      }
    } catch (_) {}
  }

  void _convertir() {
    final double? montant =
        double.tryParse(_montantController.text.replaceAll(',', '.'));

    if (montant == null) {
      setState(() {
        _resultat = 'Veuillez saisir un montant valide !';
      });
      return;
    }

    setState(() {
      if (_conversionType == 'dinar_to_euro') {
        final double res = montant / _tauxChange;
        _resultat = 'Le résultat est ${res.toStringAsFixed(3)} euros !';
      } else {
        final double res = montant * _tauxChange;
        _resultat = 'Le résultat est ${res.toStringAsFixed(3)} dinars !';
      }
    });
  }

  @override
  void dispose() {
    _montantController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFEF7FF),
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: const Text(
          'TP1 App',
          style: TextStyle(color: Colors.black87),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _montantController,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Montant',
              ),
            ),
            const SizedBox(height: 16),
            RadioListTile<String>(
              title: const Text('Dinar ➡️ Euro'),
              value: 'dinar_to_euro',
              groupValue: _conversionType,
              onChanged: (value) {
                setState(() {
                  _conversionType = value!;
                });
              },
            ),
            RadioListTile<String>(
              title: const Text('Euro ➡️ Dinar'),
              value: 'euro_to_dinar',
              groupValue: _conversionType,
              onChanged: (value) {
                setState(() {
                  _conversionType = value!;
                });
              },
            ),
            const SizedBox(height: 16),
            Text(
              _resultat,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.red,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: 180,
              height: 46,
              child: ElevatedButton(
                onPressed: _convertir,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFCE93D8),
                  foregroundColor: Colors.purple.shade800,
                  shape: const StadiumBorder(),
                  elevation: 0,
                ),
                child: const Text(
                  'CONVERTIR',
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.8,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Text(
              '1 € = ${_tauxChange.toStringAsFixed(3)} DT (${_tauxEnDirect ? 'en direct' : 'par défaut'})',
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
