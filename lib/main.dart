import 'package:flutter/material.dart';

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

  static const double _tauxChange = 3.4;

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
          ],
        ),
      ),
    );
  }
}
