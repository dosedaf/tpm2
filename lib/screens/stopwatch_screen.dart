import 'package:flutter/material.dart';
import 'dart:async';

class StopwatchScreen extends StatefulWidget {
  const StopwatchScreen({super.key});

  @override
  State<StopwatchScreen> createState() => _StopwatchScreenState();
}

class _StopwatchScreenState extends State<StopwatchScreen> {
  Timer? _timer;
  int _ms = 0;
  bool _running = false;
  final List<String> _laps = [];

  void _start() {
    _timer = Timer.periodic(const Duration(milliseconds: 10), (_) {
      setState(() => _ms += 10);
    });
    setState(() => _running = true);
  }

  void _pause() {
    _timer?.cancel();
    setState(() => _running = false);
  }

  void _reset() {
    _timer?.cancel();
    setState(() {
      _running = false;
      _ms = 0;
      _laps.clear();
    });
  }

  void _lap() {
    setState(() => _laps.insert(0, _formatTime(_ms)));
  }

  String _formatTime(int ms) {
    final m = (ms ~/ 60000).toString().padLeft(2, '0');
    final s = ((ms % 60000) ~/ 1000).toString().padLeft(2, '0');
    final c = ((ms % 1000) ~/ 10).toString().padLeft(2, '0');
    return '$m:$s.$c';
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final timeStr = _formatTime(_ms);
    const tealColor = Color(0xFF00838F);

    return Scaffold(
      backgroundColor: const Color(0xFFEEF2FF),
      appBar: AppBar(title: const Text('Stopwatch')),
      body: Column(
        children: [
          // Clock display
          Container(
            color: tealColor,
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 40),
            child: Column(
              children: [
                Text(
                  timeStr,
                  style: const TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 56,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 4,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _running ? '● BERJALAN' : (_ms > 0 ? '⏸ DIJEDA' : '⏹ BERHENTI'),
                  style: TextStyle(
                    color: _running ? Colors.greenAccent : Colors.white60,
                    fontSize: 14,
                    letterSpacing: 2,
                  ),
                ),
              ],
            ),
          ),

          // Buttons
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _circleButton(
                  icon: Icons.refresh,
                  label: 'Reset',
                  onTap: _reset,
                  color: Colors.grey,
                ),
                _circleButton(
                  icon: _running ? Icons.pause : Icons.play_arrow,
                  label: _running ? 'Pause' : 'Start',
                  onTap: _running ? _pause : _start,
                  color: _running ? Colors.orange : tealColor,
                  large: true,
                ),
                _circleButton(
                  icon: Icons.flag,
                  label: 'Lap',
                  onTap: _running ? _lap : null,
                  color: Colors.blue,
                ),
              ],
            ),
          ),

          // Lap list
          if (_laps.isNotEmpty) ...[
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Icon(Icons.flag, size: 16, color: Colors.grey),
                  SizedBox(width: 6),
                  Text('Lap', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                itemCount: _laps.length,
                itemBuilder: (context, i) {
                  return Card(
                    margin: const EdgeInsets.only(bottom: 6),
                    child: ListTile(
                      dense: true,
                      leading: CircleAvatar(
                        backgroundColor: tealColor,
                        radius: 14,
                        child: Text(
                          '${_laps.length - i}',
                          style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold),
                        ),
                      ),
                      title: Text(
                        _laps[i],
                        style: const TextStyle(fontFamily: 'monospace', fontSize: 20, fontWeight: FontWeight.w600),
                      ),
                    ),
                  );
                },
              ),
            ),
          ] else
            const Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.timer_outlined, size: 60, color: Colors.grey),
                    SizedBox(height: 8),
                    Text('Tekan Start untuk mulai', style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _circleButton({
    required IconData icon,
    required String label,
    required VoidCallback? onTap,
    required Color color,
    bool large = false,
  }) {
    final size = large ? 72.0 : 54.0;
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              color: onTap == null ? Colors.grey.shade300 : color,
              shape: BoxShape.circle,
              boxShadow: onTap == null ? [] : [
                BoxShadow(color: color.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 4)),
              ],
            ),
            child: Icon(icon, color: Colors.white, size: large ? 36 : 26),
          ),
          const SizedBox(height: 6),
          Text(label, style: TextStyle(fontSize: 12, color: onTap == null ? Colors.grey : color)),
        ],
      ),
    );
  }
}
