import 'package:flutter/material.dart';

class ErrorHandlingPage extends StatefulWidget {
  const ErrorHandlingPage({super.key});

  @override
  State<ErrorHandlingPage> createState() => _ErrorHandlingPageState();
}

class _ErrorHandlingPageState extends State<ErrorHandlingPage> {
  String _resultWithHandling = 'Ergebnis mit Fehlerbehandlung: Warten...';
  String _resultWithoutHandling = 'Ergebnis ohne Fehlerbehandlung: Warten...';

  double _divide(int a, int b) {
    if (b == 0) {
      throw Exception('Division durch Null ist nicht erlaubt.');
    }
    return a / b;
  }

  void _performActionWithoutHandling() {
    setState(() {
      _resultWithoutHandling = 'Aktion wird ausgeführt...';
    });

    double result = _divide(10, 0);
    setState(() {
      _resultWithoutHandling = 'Ergebnis: $result';
    });
  }

  // Beispiel mit Fehlerbehandlung mit try-catch
  void _performActionWithHandling() {
    setState(() {
      _resultWithHandling = 'Aktion wird ausgeführt...';
    });
    try {
      double result = _divide(10, 0);
      setState(() {
        _resultWithHandling = 'Ergebnis: $result';
      });
    } catch (e) {
      setState(() {
        _resultWithHandling =
            'Fehlerbehandlung erfolgreich! Ein Fehler ist aufgetreten: ${e.toString()}';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter Error-Handling Demo')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              // Bereich für das Beispiel ohne Fehlerbehandlung
              Card(
                elevation: 4,
                margin: const EdgeInsets.symmetric(vertical: 10),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      const Text(
                        'Ohne Fehlerbehandlung',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        _resultWithoutHandling,
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.red),
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: _performActionWithoutHandling,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                        ),
                        child: const Text('Aktion ausführen (ohne Handling)'),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 40),

              // Bereich für das Beispiel mit Fehlerbehandlung
              Card(
                elevation: 4,
                margin: const EdgeInsets.symmetric(vertical: 10),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      const Text(
                        'Mit Fehlerbehandlung',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        _resultWithHandling,
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.green),
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: _performActionWithHandling,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                        ),
                        child: const Text('Aktion ausführen (mit Handling)'),
                      ),
                    ],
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
