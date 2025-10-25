import 'package:flutter/material.dart';
import 'models/conversion.dart';

void main() {
  runApp(const ConversionApp());
}

/// Root widget of the Conversion App
///
/// This app allows users to convert between various metric and imperial units
/// for both distance and weight measurements.
class ConversionApp extends StatelessWidget {
  const ConversionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Unit Converter',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: const ConversionPage(),
    );
  }
}

/// Main conversion page widget
///
/// Displays tabs for distance and weight conversions with dropdowns
/// and input fields for unit selection and value entry
class ConversionPage extends StatefulWidget {
  const ConversionPage({super.key});

  @override
  State<ConversionPage> createState() => _ConversionPageState();
}

/// State class for ConversionPage
///
/// Manages the conversion logic and UI state for both distance and weight tabs
class _ConversionPageState extends State<ConversionPage>
    with SingleTickerProviderStateMixin {
  // Distance conversion state
  late DistanceUnit _fromDistanceUnit = DistanceUnit.kilometer;
  late DistanceUnit _toDistanceUnit = DistanceUnit.mile;
  late TextEditingController _distanceInputController = TextEditingController();
  double _distanceResult = 0.0;

  // Weight conversion state
  late WeightUnit _fromWeightUnit = WeightUnit.kilogram;
  late WeightUnit _toWeightUnit = WeightUnit.pound;
  late TextEditingController _weightInputController = TextEditingController();
  double _weightResult = 0.0;

  // Tab controller
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _distanceInputController.addListener(_updateDistanceConversion);
    _weightInputController.addListener(_updateWeightConversion);
  }

  @override
  void dispose() {
    _distanceInputController.dispose();
    _weightInputController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  /// Updates the distance conversion result based on input
  void _updateDistanceConversion() {
    final input = double.tryParse(_distanceInputController.text);
    setState(() {
      if (input != null && input >= 0) {
        _distanceResult = DistanceConverter.convert(
          input,
          _fromDistanceUnit,
          _toDistanceUnit,
        );
      } else {
        _distanceResult = 0.0;
      }
    });
  }

  /// Updates the weight conversion result based on input
  void _updateWeightConversion() {
    final input = double.tryParse(_weightInputController.text);
    setState(() {
      if (input != null && input >= 0) {
        _weightResult = WeightConverter.convert(
          input,
          _fromWeightUnit,
          _toWeightUnit,
        );
      } else {
        _weightResult = 0.0;
      }
    });
  }

  /// Swaps the from and to units for distance conversion
  void _swapDistanceUnits() {
    setState(() {
      final temp = _fromDistanceUnit;
      _fromDistanceUnit = _toDistanceUnit;
      _toDistanceUnit = temp;
      _updateDistanceConversion();
    });
  }

  /// Swaps the from and to units for weight conversion
  void _swapWeightUnits() {
    setState(() {
      final temp = _fromWeightUnit;
      _fromWeightUnit = _toWeightUnit;
      _toWeightUnit = temp;
      _updateWeightConversion();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Unit Converter',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Tab bar for switching between distance and weight
          TabBar(
            controller: _tabController,
            tabs: const [
              Tab(icon: Icon(Icons.straighten), text: 'Distance'),
              Tab(icon: Icon(Icons.scale), text: 'Weight'),
            ],
          ),
          // Tab bar content
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                // Distance conversion tab
                _buildDistanceTab(),
                // Weight conversion tab
                _buildWeightTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Builds the distance conversion tab UI
  Widget _buildDistanceTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 16),
          const Text(
            'Distance Conversion',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          // From unit section
          Text('From', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          DropdownButton<DistanceUnit>(
            isExpanded: true,
            value: _fromDistanceUnit,
            items: DistanceUnit.values.map((unit) {
              return DropdownMenuItem(
                value: unit,
                child: Text(DistanceConverter.getUnitName(unit)),
              );
            }).toList(),
            onChanged: (unit) {
              if (unit != null) {
                setState(() {
                  _fromDistanceUnit = unit;
                  _updateDistanceConversion();
                });
              }
            },
          ),
          const SizedBox(height: 16),
          // Input field
          TextField(
            controller: _distanceInputController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: 'Enter value',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              prefixIcon: const Icon(Icons.input),
            ),
          ),
          const SizedBox(height: 24),
          // Swap button
          Center(
            child: FloatingActionButton(
              mini: true,
              onPressed: _swapDistanceUnits,
              tooltip: 'Swap units',
              child: const Icon(Icons.swap_vert),
            ),
          ),
          const SizedBox(height: 24),
          // To unit section
          Text('To', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          DropdownButton<DistanceUnit>(
            isExpanded: true,
            value: _toDistanceUnit,
            items: DistanceUnit.values.map((unit) {
              return DropdownMenuItem(
                value: unit,
                child: Text(DistanceConverter.getUnitName(unit)),
              );
            }).toList(),
            onChanged: (unit) {
              if (unit != null) {
                setState(() {
                  _toDistanceUnit = unit;
                  _updateDistanceConversion();
                });
              }
            },
          ),
          const SizedBox(height: 16),
          // Result display
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              children: [
                Text('Result', style: Theme.of(context).textTheme.titleSmall),
                const SizedBox(height: 8),
                Text(
                  _distanceResult.toFormattedString(),
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  DistanceConverter.getUnitName(_toDistanceUnit),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Builds the weight conversion tab UI
  Widget _buildWeightTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 16),
          const Text(
            'Weight Conversion',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          // From unit section
          Text('From', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          DropdownButton<WeightUnit>(
            isExpanded: true,
            value: _fromWeightUnit,
            items: WeightUnit.values.map((unit) {
              return DropdownMenuItem(
                value: unit,
                child: Text(WeightConverter.getUnitName(unit)),
              );
            }).toList(),
            onChanged: (unit) {
              if (unit != null) {
                setState(() {
                  _fromWeightUnit = unit;
                  _updateWeightConversion();
                });
              }
            },
          ),
          const SizedBox(height: 16),
          // Input field
          TextField(
            controller: _weightInputController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: 'Enter value',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              prefixIcon: const Icon(Icons.input),
            ),
          ),
          const SizedBox(height: 24),
          // Swap button
          Center(
            child: FloatingActionButton(
              mini: true,
              onPressed: _swapWeightUnits,
              tooltip: 'Swap units',
              child: const Icon(Icons.swap_vert),
            ),
          ),
          const SizedBox(height: 24),
          // To unit section
          Text('To', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          DropdownButton<WeightUnit>(
            isExpanded: true,
            value: _toWeightUnit,
            items: WeightUnit.values.map((unit) {
              return DropdownMenuItem(
                value: unit,
                child: Text(WeightConverter.getUnitName(unit)),
              );
            }).toList(),
            onChanged: (unit) {
              if (unit != null) {
                setState(() {
                  _toWeightUnit = unit;
                  _updateWeightConversion();
                });
              }
            },
          ),
          const SizedBox(height: 16),
          // Result display
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              children: [
                Text('Result', style: Theme.of(context).textTheme.titleSmall),
                const SizedBox(height: 8),
                Text(
                  _weightResult.toFormattedString(),
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  WeightConverter.getUnitName(_toWeightUnit),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
