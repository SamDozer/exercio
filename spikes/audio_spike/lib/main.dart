import 'dart:async';

import 'package:flutter/material.dart';

import 'engine_channel.dart';

void main() {
  runApp(const AudioSpikeApp());
}

class AudioSpikeApp extends StatelessWidget {
  const AudioSpikeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Audio Spike',
      theme: ThemeData.dark(useMaterial3: true),
      home: const SpikeHarness(),
    );
  }
}

/// SPIKE ONLY. Deliberately unstyled: this is measuring equipment, not a
/// product screen. Controls are large enough to hit with a guitar in hand.
class SpikeHarness extends StatefulWidget {
  const SpikeHarness({super.key});

  @override
  State<SpikeHarness> createState() => _SpikeHarnessState();
}

class _SpikeHarnessState extends State<SpikeHarness> {
  final EngineChannel _engine = EngineChannel();

  Diagnostics _diagnostics = Diagnostics.empty;
  Timer? _poll;
  int _bpm = 120;
  int _beatsPerBar = 4;
  String _lastAction = 'idle';
  DateTime? _startRequestedAt;
  int? _startLatencyMs;

  @override
  void initState() {
    super.initState();
    _poll = Timer.periodic(
      const Duration(milliseconds: 500),
      (_) => _refresh(),
    );
  }

  @override
  void dispose() {
    _poll?.cancel();
    super.dispose();
  }

  Future<void> _refresh() async {
    try {
      final diagnostics = await _engine.diagnostics();
      if (!mounted) return;

      // First beat after a start request gives us the observed start latency.
      if (_startRequestedAt != null && diagnostics.beatCount > 0) {
        _startLatencyMs =
            DateTime.now().difference(_startRequestedAt!).inMilliseconds;
        _startRequestedAt = null;
      }

      setState(() => _diagnostics = diagnostics);
    } on Object catch (error) {
      if (!mounted) return;
      setState(() => _lastAction = 'diagnostics failed: $error');
    }
  }

  Future<void> _run(String label, Future<void> Function() action) async {
    try {
      await action();
      if (mounted) setState(() => _lastAction = label);
    } on Object catch (error) {
      if (mounted) setState(() => _lastAction = '$label failed: $error');
    }
  }

  @override
  Widget build(BuildContext context) {
    final d = _diagnostics;

    return Scaffold(
      appBar: AppBar(title: const Text('Audio Spike — S2')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _DiagnosticsPanel(
              diagnostics: d,
              startLatencyMs: _startLatencyMs,
              lastAction: _lastAction,
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: FilledButton(
                    onPressed: () {
                      _startRequestedAt = DateTime.now();
                      _startLatencyMs = null;
                      _run(
                        'start',
                        () => _engine.start(
                          bpm: _bpm,
                          beatsPerBar: _beatsPerBar,
                        ),
                      );
                    },
                    child: const Padding(
                      padding: EdgeInsets.symmetric(vertical: 16),
                      child: Text('START'),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton.tonal(
                    onPressed: () => _run('stop', _engine.stop),
                    child: const Padding(
                      padding: EdgeInsets.symmetric(vertical: 16),
                      child: Text('STOP'),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text('BPM: $_bpm', style: const TextStyle(fontSize: 20)),
            Slider(
              value: _bpm.toDouble(),
              min: 40,
              max: 240,
              divisions: 200,
              label: '$_bpm',
              onChanged: (value) => setState(() => _bpm = value.round()),
              onChangeEnd: (value) =>
                  _run('setBpm ${value.round()}', () => _engine.setBpm(value.round())),
            ),
            Wrap(
              spacing: 8,
              children: [60, 90, 120, 160, 200]
                  .map(
                    (bpm) => OutlinedButton(
                      onPressed: () {
                        setState(() => _bpm = bpm);
                        _run('setBpm $bpm', () => _engine.setBpm(bpm));
                      },
                      child: Text('$bpm'),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 24),
            Text('Beats per bar: $_beatsPerBar (1 = no accent)'),
            Wrap(
              spacing: 8,
              children: [1, 3, 4, 6]
                  .map(
                    (bar) => OutlinedButton(
                      onPressed: () {
                        setState(() => _beatsPerBar = bar);
                        _run(
                          'beatsPerBar $bar',
                          () => _engine.setBeatsPerBar(bar),
                        );
                      },
                      child: Text('$bar'),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 24),
            const Text(
              'Cues — trigger these WHILE the metronome runs',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            FilledButton.tonal(
              onPressed: () => _run(
                'exercise cue',
                () => _engine.cue(SpikeSound.exerciseCue),
              ),
              child: const Padding(
                padding: EdgeInsets.symmetric(vertical: 16),
                child: Text('EXERCISE TARGET CUE'),
              ),
            ),
            const SizedBox(height: 8),
            FilledButton.tonal(
              onPressed: () => _run(
                'section cue',
                () => _engine.cue(SpikeSound.sectionCue),
              ),
              child: const Padding(
                padding: EdgeInsets.symmetric(vertical: 16),
                child: Text('SECTION TARGET CUE'),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => _run(
                      'regular beat',
                      () => _engine.cue(SpikeSound.regularBeat),
                    ),
                    child: const Text('Beat (solo)'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => _run(
                      'accented beat',
                      () => _engine.cue(SpikeSound.accentedBeat),
                    ),
                    child: const Text('Accent (solo)'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _DiagnosticsPanel extends StatelessWidget {
  const _DiagnosticsPanel({
    required this.diagnostics,
    required this.startLatencyMs,
    required this.lastAction,
  });

  final Diagnostics diagnostics;
  final int? startLatencyMs;
  final String lastAction;

  @override
  Widget build(BuildContext context) {
    final d = diagnostics;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              d.running ? 'RUNNING' : 'STOPPED',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: d.running ? Colors.greenAccent : Colors.grey,
              ),
            ),
            const SizedBox(height: 12),
            _row('Drift', '${d.driftMs.toStringAsFixed(1)} ms'),
            _row('Drift / min', '${d.driftMsPerMinute.toStringAsFixed(2)} ms'),
            _row(
              'Underruns',
              '${d.underrunCount}',
              alert: d.underrunCount > 0,
            ),
            _row('Beats', '${d.beatCount}'),
            _row('BPM (engine)', '${d.bpm}'),
            _row('Frames / beat', '${d.framesPerBeat}'),
            _row('Sample rate', '${d.sampleRate} Hz'),
            _row('Buffer frames', '${d.bufferFrames}'),
            if (startLatencyMs != null)
              _row('Start latency', '≤ $startLatencyMs ms (polled)'),
            const Divider(),
            Text('Last action: $lastAction'),
          ],
        ),
      ),
    );
  }

  Widget _row(String label, String value, {bool alert = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(
            value,
            style: TextStyle(
              fontFeatures: const [FontFeature.tabularFigures()],
              fontWeight: FontWeight.bold,
              color: alert ? Colors.redAccent : null,
            ),
          ),
        ],
      ),
    );
  }
}
