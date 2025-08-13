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
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const UnitConverterScreen(),
    );
  }
}

class UnitConverterScreen extends StatefulWidget {
  const UnitConverterScreen({super.key});

  @override
  State<UnitConverterScreen> createState() => _UnitConverterScreenState();
}

class _UnitConverterScreenState extends State<UnitConverterScreen> {
  final List<Unit> units = [
    Unit('Centimeters', 0.01),
    Unit('Meters', 1.0),
    Unit('Feet', 0.3048),
    Unit('Millimeters', 0.001),
  ];

  String inputUnit = "Meters";
  String outputUnit = "Meters";
  double inputFactor = 1.0;
  double outputFactor = 1.0;
  String inputValue = '';
  String outputValue = '';

  @override
  void initState() {
    super.initState();
    // Inicializar factores
    inputFactor = units.firstWhere((u) => u.name == inputUnit).factor;
    outputFactor = units.firstWhere((u) => u.name == outputUnit).factor;
  }

  void convertUnit() {
    final input = double.tryParse(inputValue) ?? 0.0;
    final result =
        ((input * inputFactor / outputFactor) * 100).roundToDouble() / 100.0;

    setState(() {
      outputValue = result.toString();
    });
  }

  Widget _buildUnitDropdown(String selectedUnit, Function(String) onChanged) {
    return DropdownButton<String>(
      value: selectedUnit,
      borderRadius: BorderRadius.circular(12),
      dropdownColor: Colors.indigo.shade100,
      onChanged: (String? newValue) {
        if (newValue != null) {
          onChanged(newValue);
        }
      },
      items: units
          .map((unit) => DropdownMenuItem(
                value: unit.name,
                child: Text(unit.name),
              ))
          .toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
          AppBar(title: const Text("Unit converter"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 20),
              TextField(
                onChanged: (value) {
                  setState(() {
                    inputValue = value;
                    convertUnit();
                  });
                },
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Ingrese el valor',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(22),
                  ),
                  fillColor: Colors.indigo.shade50,
                  filled: true,
                ),
              ),
              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: _buildUnitDropdown(inputUnit, (newUnit) {
                      setState(() {
                        inputUnit = newUnit;
                        inputFactor = units
                            .firstWhere((u) => u.name == inputUnit)
                            .factor;
                        convertUnit();
                      });
                    }),
                  ),
                  const SizedBox(width: 16),
                  const Icon(Icons.swap_horiz,
                      size: 32, color: Colors.indigo),
                  Expanded(
                    child: _buildUnitDropdown(outputUnit, (newUnit) {
                      setState(() {
                        outputUnit = newUnit;
                        outputFactor = units
                            .firstWhere((u) => u.name == outputUnit)
                            .factor;
                        convertUnit();
                      });
                    }),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              AnimatedContainer(
                duration: const Duration(milliseconds: 500),
                curve: Curves.easeInOut,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.indigo.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      'Result',
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium
                          ?.copyWith(color: Colors.indigo),
                    ),
                    const SizedBox(height: 10),

                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      transitionBuilder: (Widget child,
                          Animation<double> animation) {
                        return FadeTransition(
                            opacity: animation, child: child);
                      },
                      child: Text(
                        '$outputValue $outputUnit',
                        key: ValueKey<String>(outputValue),
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class Unit {
  final String name;
  final double factor;

  Unit(this.name, this.factor);
}
