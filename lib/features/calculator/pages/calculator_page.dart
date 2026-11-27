import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  final TextEditingController _billController = TextEditingController();

  int _selectedTip = 15;
  double? _tipAmount;
  double? _totalAmount;

  final List<int> _tipOptions = [10, 15, 20, 25];

  void _calculate() {
    final bill = double.tryParse(
      _billController.text.trim().replaceAll(',', '.'),
    );

    if (bill == null || bill <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Ingresa un importe válido.')),
      );
      return;
    }

    setState(() {
      _tipAmount = bill * (_selectedTip / 100);
      _totalAmount = bill + _tipAmount!;
    });

    FocusScope.of(context).unfocus();
  }

  void _reset() {
    setState(() {
      _billController.clear();
      _tipAmount = null;
      _totalAmount = null;
      _selectedTip = 15;
    });
  }

  @override
  void dispose() {
    _billController.dispose();
    super.dispose();
  }

  String _formatMoney(double amount) {
    return '\$${amount.toStringAsFixed(2)} MXN';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primaryColor = theme.colorScheme.primary;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Calcula cuánto dejar de propina en tu cuenta.',
            style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
          ),
          const SizedBox(height: 28),

          // el total de la cuenta
          const Text(
            'Importe de la cuenta',
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _billController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
            ],
            decoration: InputDecoration(
              hintText: 'Ej. 500.00',
              prefixText: '\$ ',
              suffixText: 'MXN',
              filled: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
            ),
            onChanged: (_) {
              setState(() {
                _tipAmount = null;
                _totalAmount = null;
              });
            },
          ),
          const SizedBox(height: 28),

          // elejimos el porcentaje de la propina
          const Text(
            'Selecciona el porcentaje',
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: _tipOptions.map((percentage) {
              final selected = _selectedTip == percentage;

              return ChoiceChip(
                label: Text('$percentage%'),
                selected: selected,
                onSelected: (_) {
                  setState(() {
                    _selectedTip = percentage;
                    _tipAmount = null;
                    _totalAmount = null;
                  });
                },
                selectedColor: primaryColor.withValues(alpha: 0.18),
                labelStyle: TextStyle(
                  color: selected ? primaryColor : Colors.black87,
                  fontWeight: FontWeight.w600,
                ),
                side: BorderSide(
                  color: selected ? primaryColor : Colors.grey.shade300,
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 30),

          // boton para calcular la propina
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: _calculate,
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text(
                'Calcular propina',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),

          // mostramos el calculo y el total a pagar
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 350),
            switchInCurve: Curves.easeOutBack,
            switchOutCurve: Curves.easeIn,
            transitionBuilder: (child, animation) {
              return FadeTransition(
                opacity: animation,
                child: ScaleTransition(scale: animation, child: child),
              );
            },
            child: _tipAmount != null && _totalAmount != null
                ? Column(
                    key: ValueKey('$_selectedTip-$_tipAmount-$_totalAmount'),
                    children: [
                      const SizedBox(height: 28),
                      Card(
                        elevation: 0,
                        color: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Resultado',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 20),
                              _resultRow(
                                'Propina ($_selectedTip%)',
                                _formatMoney(_tipAmount!),
                              ),
                              const Divider(height: 28),
                              _resultRow(
                                'Total a pagar',
                                _formatMoney(_totalAmount!),
                                isTotal: true,
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: TextButton.icon(
                          onPressed: _reset,
                          icon: const Icon(Icons.refresh),
                          label: const Text('Nueva cuenta'),
                        ),
                      ),
                    ],
                  )
                : const SizedBox.shrink(key: ValueKey('empty-result')),
          ),
        ],
      ),
    );
  }

  Widget _resultRow(String label, String value, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              fontSize: isTotal ? 16 : 14,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Text(
          value,
          style: TextStyle(
            fontSize: isTotal ? 18 : 14,
            fontWeight: FontWeight.bold,
            color: isTotal ? Theme.of(context).colorScheme.primary : null,
          ),
        ),
      ],
    );
  }
}
