import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    home: ImcCalculator(),
    debugShowCheckedModeBanner: false,
  ));
}

class ImcCalculator extends StatefulWidget {
  const ImcCalculator({super.key});

  @override
  State<ImcCalculator> createState() => _ImcCalculatorState();
}

class _ImcCalculatorState extends State<ImcCalculator> {
  final TextEditingController weightController = TextEditingController();
  final TextEditingController heightController = TextEditingController();
  GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  String _infoText = "Informe seus dados!";
  Color _resultColor = Colors.black54;

  void _resetFields() {
    weightController.clear();
    heightController.clear();
    setState(() {
      _infoText = "Informe seus dados!";
      _resultColor = Colors.black54;
      _formKey = GlobalKey<FormState>();
    });
  }

  void _calculate() {
    if (_formKey.currentState!.validate()) {
      double weight = double.parse(weightController.text.replaceAll(',', '.'));
      double height = double.parse(heightController.text.replaceAll(',', '.'));
      double imc = weight / (height * height);

      setState(() {
        if (imc < 18.5) {
          _infoText =
              "IMC: ${imc.toStringAsFixed(2)}\nClassificação: Abaixo do peso";
          _resultColor = Colors.orange;
        } else if (imc >= 18.5 && imc < 24.9) {
          _infoText =
              "IMC: ${imc.toStringAsFixed(2)}\nClassificação: Peso normal";
          _resultColor = Colors.green;
        } else if (imc >= 25 && imc <= 29.9) {
          _infoText =
              "IMC: ${imc.toStringAsFixed(2)}\nClassificação: Sobrepeso";
          _resultColor = Colors.orange;
        } else {
          _infoText =
              "IMC: ${imc.toStringAsFixed(2)}\nClassificação: Obesidade";
          _resultColor = Colors.red;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Calculadora de IMC"),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _resetFields,
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Icon(Icons.person_outline,
                  size: 120.0, color: Colors.blueAccent),
              const SizedBox(height: 20),
              TextFormField(
                controller: weightController,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  labelText: "Peso (kg)",
                  border: OutlineInputBorder(),
                ),
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 20.0),
                validator: (value) {
                  if (value == null || value.isEmpty) return "Insira o peso!";
                  return null;
                },
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: heightController,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  labelText: "Altura (m)",
                  border: OutlineInputBorder(),
                ),
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 20.0),
                validator: (value) {
                  if (value == null || value.isEmpty) return "Insira a altura!";
                  return null;
                },
              ),
              const SizedBox(height: 30),
              SizedBox(
                height: 50.0,
                child: ElevatedButton(
                  onPressed: _calculate,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text("Calcular IMC",
                      style: TextStyle(fontSize: 20)),
                ),
              ),
              const SizedBox(height: 30),
              Text(
                _infoText,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: _resultColor,
                  fontSize: 22.0,
                  fontWeight: FontWeight.bold,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
