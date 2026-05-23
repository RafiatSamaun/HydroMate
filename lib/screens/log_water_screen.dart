import 'package:flutter/material.dart';

class LogWaterScreen extends StatefulWidget {
  const LogWaterScreen({super.key});
  @override
  State<LogWaterScreen> createState() => _LogWaterScreenState();
}

class _LogWaterScreenState extends State<LogWaterScreen> {
  int _amount = 500;
  String _unit = 'ml';
  final _noteController = TextEditingController();
  final List<int> _presets = [250, 350, 500, 750];

  void _increment() => setState(() => _amount += 250);
  void _decrement() {
    if (_amount > 250) setState(() => _amount -= 250);
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFFD0F1FA),
        elevation: 0,
        leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Color(0xFF00B4D8)),
            onPressed: () => Navigator.pop(context)),
        title: const Text('Log Water',
            style: TextStyle(
                color: Color(0xFF003F5C),
                fontWeight: FontWeight.bold,
                fontSize: 16)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const SizedBox(height: 8),
          const Text('How much water did you drink?',
              style: TextStyle(fontSize: 13, color: Color(0xFF5A8A9A))),
          const SizedBox(height: 20),

          // AMOUNT DISPLAY
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 22),
            decoration: BoxDecoration(
                color: const Color(0xFFE8F8FD),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFF00B4D8), width: 2)),
            child: Column(children: [
              Text('$_amount',
                  style: const TextStyle(
                      fontSize: 44,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF003F5C))),
              Text(_unit,
                  style:
                      const TextStyle(fontSize: 16, color: Color(0xFF5A8A9A))),
            ]),
          ),
          const SizedBox(height: 12),

          // STEPPER
          Row(children: [
            Expanded(
                child: ElevatedButton(
                    onPressed: _decrement,
                    style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF00B4D8),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20)),
                        padding: const EdgeInsets.symmetric(vertical: 12)),
                    child: const Text('−',
                        style: TextStyle(
                            fontSize: 22,
                            color: Colors.white,
                            fontWeight: FontWeight.bold)))),
            const Expanded(
                child: Center(
                    child: Text('250 ml per step',
                        style: TextStyle(
                            fontSize: 11, color: Color(0xFF5A8A9A))))),
            Expanded(
                child: ElevatedButton(
                    onPressed: _increment,
                    style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF00B4D8),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20)),
                        padding: const EdgeInsets.symmetric(vertical: 12)),
                    child: const Text('+',
                        style: TextStyle(
                            fontSize: 22,
                            color: Colors.white,
                            fontWeight: FontWeight.bold)))),
          ]),
          const SizedBox(height: 16),

          // UNIT TOGGLE
          Row(children: [
            Text('Unit: ',
                style: TextStyle(fontSize: 12, color: Colors.grey[600])),
            const SizedBox(width: 8),
            ...['ml', 'cups'].map((u) {
              final sel = _unit == u;
              return GestureDetector(
                  onTap: () => setState(() => _unit = u),
                  child: Container(
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 8),
                      decoration: BoxDecoration(
                          color: sel
                              ? const Color(0xFF00B4D8)
                              : const Color(0xFFE8F8FD),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                              color: const Color(0xFF00B4D8),
                              width: sel ? 0 : 1.5)),
                      child: Text(u,
                          style: TextStyle(
                              color:
                                  sel ? Colors.white : const Color(0xFF00B4D8),
                              fontWeight: FontWeight.bold,
                              fontSize: 13))));
            }),
          ]),
          const SizedBox(height: 16),

          // PRESETS
          Text('Quick amounts:',
              style: TextStyle(fontSize: 12, color: Colors.grey[600])),
          const SizedBox(height: 8),
          Row(
              children: _presets.map((v) {
            final sel = _amount == v;
            return Expanded(
                child: GestureDetector(
                    onTap: () => setState(() => _amount = v),
                    child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 3),
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                            color: sel
                                ? const Color(0xFF00B4D8)
                                : const Color(0xFFE8F8FD),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                                color: const Color(0xFF00B4D8),
                                width: sel ? 0 : 1)),
                        alignment: Alignment.center,
                        child: Text('$v ml',
                            style: TextStyle(
                                fontSize: 11,
                                color: sel
                                    ? Colors.white
                                    : const Color(0xFF00B4D8),
                                fontWeight: FontWeight.w600)))));
          }).toList()),
          const SizedBox(height: 32),

          // ADD BUTTON
          SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                  onPressed: () => Navigator.pop(context, _amount),
                  style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF00B4D8),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(26)),
                      elevation: 0),
                  child: const Text('Add to Today',
                      style: TextStyle(
                          fontSize: 15, fontWeight: FontWeight.bold)))),
          const SizedBox(height: 40),
        ]),
      ),
    );
  }
}
