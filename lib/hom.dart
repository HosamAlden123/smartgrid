import 'dart:async';
import 'dart:math';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_database/firebase_database.dart';

// ─────────────────────────────────────────
// Model — يطابق Firebase تبعتك بالضبط
// ─────────────────────────────────────────
class SensorReading {
  final double voltage;
  final double current;
  final double activePower;
  final double activeEnergy;
  final double frequency;
  final double powerFactor;

  const SensorReading({
    required this.voltage,
    required this.current,
    required this.activePower,
    required this.activeEnergy,
    required this.frequency,
    required this.powerFactor,
  });

  factory SensorReading.fromMap(Map<dynamic, dynamic> map) {
    return SensorReading(
      voltage: (map['voltage'] ?? 0).toDouble(),
      current: (map['current'] ?? 0).toDouble(),
      activePower: (map['activePower'] ?? 0).toDouble(),
      activeEnergy: (map['activeEnergy'] ?? 0).toDouble(),
      frequency: (map['frequency'] ?? 0).toDouble(),
      powerFactor: (map['powerFactor'] ?? 0).toDouble(),
    );
  }

  static const SensorReading empty = SensorReading(
    voltage: 0,
    current: 0,
    activePower: 0,
    activeEnergy: 0,
    frequency: 0,
    powerFactor: 0,
  );
}

// ─────────────────────────────────────────
// HomeScreen
// ─────────────────────────────────────────
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  SensorReading _reading = SensorReading.empty;
  String _deviceId = '';
  bool _isLoading = true;
  String? _error;

  StreamSubscription<DatabaseEvent>? _readingSub;

  late AnimationController _gaugeCtrl;
  late Animation<double> _gaugeAnim;
  double _prevFraction = 0;

  @override
  void initState() {
    super.initState();
    _gaugeCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _gaugeAnim = CurvedAnimation(parent: _gaugeCtrl, curve: Curves.easeInOut);
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      final db = FirebaseDatabase.instanceFor(
        app: Firebase.app(),
        databaseURL: 'https://smartgrid-e9bc9-default-rtdb.firebaseio.com',
      );

      final deviceId = "SG-001";

      setState(() => _deviceId = deviceId);

      _readingSub = db
          .ref('readings/$deviceId/latest')
          .onValue
          .listen(
            (event) {
              if (!event.snapshot.exists || event.snapshot.value == null) {
                setState(() {
                  _error = 'لا توجد بيانات بعد لهذا الجهاز';
                  _isLoading = false;
                });
                return;
              }

              final map = Map<dynamic, dynamic>.from(
                event.snapshot.value as Map,
              );
              final data = SensorReading.fromMap(map);
              final newFraction = (data.activePower / 5000).clamp(0.0, 1.0);

              if ((newFraction - _prevFraction).abs() > 0.04) {
                _gaugeCtrl
                  ..reset()
                  ..forward();
                _prevFraction = newFraction;
              }

              setState(() {
                _reading = data;
                _isLoading = false;
                _error = null;
              });
            },
            onError: (_) {
              setState(() {
                _error = 'تعذّر قراءة بيانات الجهاز';
                _isLoading = false;
              });
            },
          );
    } catch (e) {
      setState(() {
        _error = e.toString();
        _isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _readingSub?.cancel();
    _gaugeCtrl.dispose();
    super.dispose();
  }

  double get _gaugeFraction => (_reading.activePower / 5000).clamp(0.0, 1.0);

  // لون العقرب يتغير: أخضر → برتقالي → أحمر
  Color get _gaugeColor {
    if (_gaugeFraction < 0.5) return const Color(0xFF22C55E);
    if (_gaugeFraction < 0.8) return const Color(0xFFF59E0B);
    return const Color(0xFFEF4444);
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF0F4F8),
        body: SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              Expanded(
                child: _isLoading
                    ? _buildLoading()
                    : _error != null
                    ? _buildError()
                    : _buildContent(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── Header ──────────────────────────────
  Widget _buildHeader() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFBBF24), Color(0xFFF59E0B)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFFBBF24).withOpacity(0.35),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Center(
                  child: Text('⚡', style: TextStyle(fontSize: 22)),
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Smart Grid',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
                  ),
                  Text(
                    'شبكة ذكية للطاقة',
                    style: TextStyle(
                      fontSize: 12,
                      color: const Color(0xFF64748B),
                    ),
                  ),
                ],
              ),
            ],
          ),
          // Device ID badge

        ],
      ),
    );
  }

  // ── Loading ──────────────────────────────
  Widget _buildLoading() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircularProgressIndicator(color: Color(0xFF22C55E)),
          const SizedBox(height: 16),
          Text(
            'جاري الاتصال بالجهاز...',
            style: TextStyle(fontSize: 14, color: const Color(0xFF64748B)),
          ),
        ],
      ),
    );
  }

  // ── Error ────────────────────────────────
  Widget _buildError() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.wifi_off_rounded,
              size: 52,
              color: Color(0xFF94A3B8),
            ),
            const SizedBox(height: 16),
            Text(
              'تعذّر الاتصال',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Text(
              _error ?? '',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, color: const Color(0xFF64748B)),
            ),
            const SizedBox(height: 24),
            TextButton.icon(
              onPressed: () {
                setState(() {
                  _isLoading = true;
                  _error = null;
                });
                _loadData();
              },
              icon: const Icon(Icons.refresh, color: Color(0xFF22C55E)),
              label: Text(
                'إعادة المحاولة',
                style: TextStyle(color: const Color(0xFF22C55E)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Main Content ─────────────────────────
  Widget _buildContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _buildGaugeCard(),
          const SizedBox(height: 14),
          _buildStatsRow(),
          const SizedBox(height: 14),
          _buildBottomRow(),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  // ── Gauge Card ──────────────────────────
  Widget _buildGaugeCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 16,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // عنوان (يمين)
          Positioned(
            top: 0,
            right: 0,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  'الاستهلاك اللحظي',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                ),
                Text(
                  'مباشر من $_deviceId',
                  style: TextStyle(
                    fontSize: 12,
                    color: const Color(0xFF64748B),
                  ),
                ),
              ],
            ),
          ),
          // Status badge (يسار)
          Positioned(
            top: 0,
            left: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
              decoration: BoxDecoration(
                color: const Color(0xFFF0FDF4),
                border: Border.all(color: const Color(0xFFBBF7D0)),
                borderRadius: BorderRadius.circular(50),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const _PulseDot(),
                  const SizedBox(width: 6),
                  Text(
                    'متصل',
                    style: GoogleFonts.cairo(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF22C55E),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Gauge
          Padding(
            padding: const EdgeInsets.only(top: 48),
            child: SizedBox(
              width: 240,
              height: 140,
              child: AnimatedBuilder(
                animation: _gaugeAnim,
                builder: (_, __) => CustomPaint(
                  painter: _GaugePainter(
                    fraction: _gaugeFraction * _gaugeAnim.value,
                    color: _gaugeColor,
                  ),
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 72),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '${_reading.activePower.toStringAsFixed(0)} W',
                            style: GoogleFonts.cairo(
                              fontSize: 36,
                              fontWeight: FontWeight.w900,
                              color: _gaugeColor,
                              height: 1,
                            ),
                          ),
                          Text(
                            'القدرة الفعّالة',
                            style: GoogleFonts.cairo(
                              fontSize: 12,
                              color: const Color(0xFF64748B),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Stats Row (Voltage · Current · Energy) ──
  Widget _buildStatsRow() {
    return Row(
      children: [
        Expanded(
          child: _StatCard(
            emoji: '🔌',
            bgColor: const Color(0xFFDBEAFE),
            label: 'الجهد',
            value: _reading.voltage.toStringAsFixed(0),
            unit: 'فولت',
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _StatCard(
            emoji: '〜',
            bgColor: const Color(0xFFBBF7D0),
            label: 'التيار',
            value: _reading.current.toStringAsFixed(1),
            unit: 'أمبير',
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _StatCard(
            emoji: '🔋',
            bgColor: const Color(0xFFFCE7F3),
            label: 'الطاقة',
            value: _reading.activeEnergy.toStringAsFixed(2),
            unit: 'ك.و.س',
          ),
        ),
      ],
    );
  }

  // ── Bottom Row (Frequency · Power Factor) ──
  Widget _buildBottomRow() {
    return Row(
      children: [
        Expanded(
          child: _InfoCard(
            emoji: '📶',
            bgColor: const Color(0xFFFED7AA),
            title: 'التردد',
            value: '${_reading.frequency.toStringAsFixed(0)} Hz',
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _InfoCard(
            emoji: '📊',
            bgColor: const Color(0xFFDDD6FE),
            title: 'معامل القدرة',
            value: _reading.powerFactor.toStringAsFixed(2),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────
// Gauge Painter
// ─────────────────────────────────────────
class _GaugePainter extends CustomPainter {
  final double fraction;
  final Color color;

  const _GaugePainter({required this.fraction, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height - 10;
    final r = size.width / 2 - 10;

    // Track
    canvas.drawArc(
      Rect.fromCircle(center: Offset(cx, cy), radius: r),
      pi,
      pi,
      false,
      Paint()
        ..color = const Color(0xFFE2E8F0)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 14
        ..strokeCap = StrokeCap.round,
    );
    // Fill
    if (fraction > 0) {
      canvas.drawArc(
        Rect.fromCircle(center: Offset(cx, cy), radius: r),
        pi,
        pi * fraction,
        false,
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = 14
          ..strokeCap = StrokeCap.round,
      );
    }
  }

  @override
  bool shouldRepaint(_GaugePainter o) =>
      o.fraction != fraction || o.color != color;
}

// ─────────────────────────────────────────
// Stat Card  (3 بطاقات الصف الأول)
// ─────────────────────────────────────────
class _StatCard extends StatelessWidget {
  final String emoji, label, value, unit;
  final Color bgColor;

  const _StatCard({
    required this.emoji,
    required this.bgColor,
    required this.label,
    required this.value,
    required this.unit,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: Text(emoji, style: const TextStyle(fontSize: 16)),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            label,
            style: GoogleFonts.cairo(
              fontSize: 11,
              color: const Color(0xFF64748B),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: GoogleFonts.cairo(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF1E293B),
            ),
          ),
          Text(
            unit,
            style: GoogleFonts.cairo(
              fontSize: 11,
              color: const Color(0xFF64748B),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────
// Info Card  (بطاقتا الصف الثاني)
// ─────────────────────────────────────────
class _InfoCard extends StatelessWidget {
  final String emoji, title, value;
  final Color bgColor;

  const _InfoCard({
    required this.emoji,
    required this.bgColor,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(emoji, style: const TextStyle(fontSize: 20)),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  title,
                  style: GoogleFonts.cairo(
                    fontSize: 12,
                    color: const Color(0xFF64748B),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: GoogleFonts.cairo(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF1E293B),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────
// Pulse Dot
// ─────────────────────────────────────────
class _PulseDot extends StatefulWidget {
  const _PulseDot();

  @override
  State<_PulseDot> createState() => _PulseDotState();
}

class _PulseDotState extends State<_PulseDot>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
    _anim = Tween<double>(
      begin: 1.0,
      end: 1.4,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _anim,
      builder: (_, __) => Transform.scale(
        scale: _anim.value,
        child: Container(
          width: 9,
          height: 9,
          decoration: const BoxDecoration(
            color: Color(0xFF22C55E),
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }
}
