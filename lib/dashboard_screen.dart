import 'package:flutter/material.dart';
import 'dart:math' as math;

// ─── Colour Palette ──────────────────────────────────────────────────────────
const Color kBgDeep = Color(0xFF071525);
const Color kBgCard = Color(0xFF0D1E30);
const Color kBgSection = Color(0xFF0A1A2B);
const Color kBgBottomNav = Color(0xFF050F1A);
const Color kBgSheet = Color(0xFF0D1E30); // bottom-sheet background
const Color kCyan = Color(0xFF00E5CC);
const Color kNeonGreen = Color(0xFF00E5CC);
const Color kGridLine = Color(0xFF00E5CC);
const Color kWhite = Colors.white;

// ─── Placeholder creator data ─────────────────────────────────────────────────
class _Creator {
  final String name;
  final String winRate;
  final String roi;
  final String buttonLabel;
  final String contract; // e.g. "Buying YES shares @ 65¢"

  const _Creator({
    required this.name,
    required this.winRate,
    required this.roi,
    required this.buttonLabel,
    required this.contract,
  });
}

const List<_Creator> _creators = [
  _Creator(
    name: 'Afee',
    winRate: '81%',
    roi: '+342%',
    buttonLabel: 'Tail Afee',
    contract: 'Buying YES shares @ 72¢',
  ),
  _Creator(
    name: 'MacroMaster',
    winRate: '74%',
    roi: '+288%',
    buttonLabel: 'Copy Macro',
    contract: 'Buying YES shares @ 65¢',
  ),
  _Creator(
    name: 'Predictr_X',
    winRate: '68%',
    roi: '+115%',
    buttonLabel: 'Tail Predictr',
    contract: 'Buying NO shares @ 38¢',
  ),
  _Creator(
    name: 'QuantAlgo',
    winRate: '71%',
    roi: '+195%',
    buttonLabel: 'Tail QuantAlgo',
    contract: 'Buying YES shares @ 58¢',
  ),
];

// ─── Bottom Nav Items ─────────────────────────────────────────────────────────
class _NavItem {
  final IconData icon;
  final String label;
  const _NavItem(this.icon, this.label);
}

const List<_NavItem> _navItems = [
  _NavItem(Icons.home_rounded, 'Home'),
  _NavItem(Icons.search_rounded, 'Leaderboard'),
  _NavItem(Icons.folder_outlined, 'Portfolio'),
  _NavItem(Icons.person_outline_rounded, 'Profile'),
];

// ─── Tail Confirmation Bottom Sheet ──────────────────────────────────────────
void showTailConfirmationSheet(BuildContext context, _Creator creator) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true, // allows sheet to resize above keyboard
    backgroundColor: Colors.transparent,
    // Lock the sheet to 430 px so it matches the mobile-frame constraint
    constraints: const BoxConstraints(maxWidth: 430),
    builder: (_) => _TailConfirmationSheet(creator: creator),
  );
}

class _TailConfirmationSheet extends StatefulWidget {
  final _Creator creator;
  const _TailConfirmationSheet({required this.creator});

  @override
  State<_TailConfirmationSheet> createState() => _TailConfirmationSheetState();
}

class _TailConfirmationSheetState extends State<_TailConfirmationSheet> {
  final TextEditingController _amountCtrl = TextEditingController();

  @override
  void dispose() {
    _amountCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Pad bottom by keyboard height so the sheet isn't hidden by the keyboard
    final double keyboardPad = MediaQuery.of(context).viewInsets.bottom;

    return Container(
      padding: EdgeInsets.fromLTRB(20, 20, 20, 24 + keyboardPad),
      decoration: const BoxDecoration(
        color: kBgSheet,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // ── Drag handle ──────────────────────────────────────────────────
          Center(
            child: Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                color: kWhite.withOpacity(0.18),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),

          // ── Header row ───────────────────────────────────────────────────
          Row(
            children: [
              const Text(
                'Confirm Tail',
                style: TextStyle(
                  color: kWhite,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.3,
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: () => Navigator.of(context).pop(),
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: kWhite.withOpacity(0.08),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.close_rounded,
                    color: kWhite.withOpacity(0.7),
                    size: 18,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // ── Creator name chip ─────────────────────────────────────────────
          Row(
            children: [
              const Icon(Icons.verified_rounded, color: kCyan, size: 16),
              const SizedBox(width: 6),
              Text(
                widget.creator.name,
                style: const TextStyle(
                  color: kCyan,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          // ── Contract description ──────────────────────────────────────────
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: kBgDeep,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: kCyan.withOpacity(0.2)),
            ),
            child: Row(
              children: [
                const Icon(Icons.receipt_long_rounded,
                    color: kCyan, size: 18),
                const SizedBox(width: 10),
                Text(
                  widget.creator.contract,
                  style: const TextStyle(
                    color: kWhite,
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // ── Investment amount input ───────────────────────────────────────
          Text(
            'Investment Amount',
            style: TextStyle(
              color: kWhite.withOpacity(0.55),
              fontSize: 12,
              letterSpacing: 0.8,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _amountCtrl,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            style: const TextStyle(color: kWhite, fontSize: 16),
            decoration: InputDecoration(
              hintText: '\$0.00',
              hintStyle: TextStyle(color: kWhite.withOpacity(0.3)),
              prefixIcon:
                  Icon(Icons.attach_money_rounded, color: kCyan, size: 20),
              filled: true,
              fillColor: kBgDeep,
              contentPadding:
                  const EdgeInsets.symmetric(vertical: 14, horizontal: 14),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: kCyan.withOpacity(0.25)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(color: kCyan, width: 1.4),
              ),
            ),
          ),

          const SizedBox(height: 28),

          // ── CONFIRM TRADE button ──────────────────────────────────────────
          SizedBox(
            height: 52,
            child: ElevatedButton(
              onPressed: () {
                // TODO: wire up trade confirmation logic
                Navigator.of(context).pop();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: kCyan,
                foregroundColor: Colors.black,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'CONFIRM TRADE',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Dashboard Screen ─────────────────────────────────────────────────────────
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedNavIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 430),
          child: Container(
            color: kBgDeep,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: MediaQuery.of(context).padding.top),
                const BankrollHeader(),
                const _AlphaFeedHeader(),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                    children: _creators
                        .map(
                          (c) => Padding(
                            padding: const EdgeInsets.only(bottom: 14),
                            child: _CreatorCard(creator: c),
                          ),
                        )
                        .toList(),
                  ),
                ),
                _SkewBottomNav(
                  selectedIndex: _selectedNavIndex,
                  onTap: (i) => setState(() => _selectedNavIndex = i),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ─── Custom Bottom Navigation Bar ────────────────────────────────────────────
class _SkewBottomNav extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTap;

  const _SkewBottomNav({required this.selectedIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 68 + MediaQuery.of(context).padding.bottom,
      decoration: BoxDecoration(
        color: kBgBottomNav,
        border: Border(
          top: BorderSide(color: kWhite.withOpacity(0.06), width: 1),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
        child: Row(
          children: List.generate(_navItems.length, (i) {
            final bool active = i == selectedIndex;
            return Expanded(
              child: GestureDetector(
                onTap: () => onTap(i),
                behavior: HitTestBehavior.opaque,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      height: 2,
                      width: active ? 36 : 0,
                      decoration: BoxDecoration(
                        color: kCyan,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Icon(
                      _navItems[i].icon,
                      color: active ? kCyan : kWhite.withOpacity(0.45),
                      size: 24,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _navItems[i].label,
                      style: TextStyle(
                        color: active ? kCyan : kWhite.withOpacity(0.45),
                        fontSize: 10,
                        fontWeight:
                            active ? FontWeight.w600 : FontWeight.w400,
                        letterSpacing: 0.2,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

// ─── Bankroll Header ──────────────────────────────────────────────────────────
class BankrollHeader extends StatelessWidget {
  const BankrollHeader({super.key});

  static const String _totalBalance = '\$14,582.50';
  static const String _plAmount = '+\$458.70';
  static const String _plPercent = '(+3.2%)';

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 180,
      child: Stack(
        children: [
          // Layer 1 – perspective grid
          Positioned.fill(child: CustomPaint(painter: _PerspectiveGridPainter())),

          // Layer 2 – radial vignette
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment.center,
                  radius: 1.1,
                  colors: [
                    kBgDeep.withOpacity(0.0),
                    kBgDeep.withOpacity(0.78),
                  ],
                ),
              ),
            ),
          ),

          // Layer 3 – text
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'TOTAL BALANCE',
                  style: TextStyle(
                    color: kWhite.withOpacity(0.6),
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 3.0,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  _totalBalance,
                  style: TextStyle(
                    color: kWhite,
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '24h P/L:  ',
                      style: TextStyle(
                        color: kWhite.withOpacity(0.55),
                        fontSize: 14,
                      ),
                    ),
                    const Text(
                      '$_plAmount  $_plPercent',
                      style: TextStyle(
                        color: kCyan,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Alpha Feed header row ────────────────────────────────────────────────────
class _AlphaFeedHeader extends StatelessWidget {
  const _AlphaFeedHeader();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: kBgSection,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          const Icon(Icons.graphic_eq_rounded, color: kCyan, size: 26),
          const SizedBox(width: 10),
          RichText(
            text: TextSpan(
              children: [
                const TextSpan(
                  text: 'Skew',
                  style: TextStyle(
                    color: kWhite,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextSpan(
                  text: '  –  ALPHA FEED',
                  style: TextStyle(
                    color: kWhite.withOpacity(0.5),
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    letterSpacing: 1.0,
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

// ─── Verified Creator Card ────────────────────────────────────────────────────
class _CreatorCard extends StatelessWidget {
  final _Creator creator;
  const _CreatorCard({required this.creator});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: kBgCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: kCyan.withOpacity(0.18), width: 1),
      ),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left: name + badge + stats
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          creator.name,
                          style: const TextStyle(
                            color: kWhite,
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 6),
                        const Icon(Icons.verified_rounded,
                            color: kCyan, size: 18),
                      ],
                    ),
                    const SizedBox(height: 8),
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: 'Win Rate: ',
                            style: TextStyle(
                                color: kWhite.withOpacity(0.65), fontSize: 13),
                          ),
                          TextSpan(
                            text: creator.winRate,
                            style: const TextStyle(
                                color: kNeonGreen,
                                fontSize: 13,
                                fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 4),
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: 'Total ROI: ',
                            style: TextStyle(
                                color: kWhite.withOpacity(0.65), fontSize: 13),
                          ),
                          TextSpan(
                            text: creator.roi,
                            style: const TextStyle(
                                color: kNeonGreen,
                                fontSize: 13,
                                fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Right: mini trend-line chart
              Container(
                width: 110,
                height: 70,
                decoration: BoxDecoration(
                  color: kBgDeep,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: kCyan.withOpacity(0.15), width: 1),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: CustomPaint(
                      painter: _MiniChartPainter(creator.name)),
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          // ── Tail / Copy button — opens confirmation sheet ─────────────────
          SizedBox(
            width: double.infinity,
            height: 44,
            child: OutlinedButton(
              onPressed: () => showTailConfirmationSheet(context, creator),
              style: OutlinedButton.styleFrom(
                foregroundColor: kCyan,
                side: const BorderSide(color: kCyan, width: 1.2),
                backgroundColor: Colors.transparent,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
              ),
              child: Text(
                creator.buttonLabel,
                style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.4),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Mini trend-line chart CustomPainter ─────────────────────────────────────
class _MiniChartPainter extends CustomPainter {
  final String seed;
  const _MiniChartPainter(this.seed);

  List<Offset> _buildPoints(Size size) {
    final int s = seed.codeUnits.fold(0, (a, b) => a + b);
    const int segments = 8;
    final List<Offset> pts = [];
    for (int i = 0; i <= segments; i++) {
      final double x = (i / segments) * size.width;
      final double trend = 1.0 - (i / segments) * 0.55;
      final double noise = math.sin((s + i * 37) * 0.7) * 0.18 +
          math.cos((s + i * 19) * 1.3) * 0.12;
      final double y = size.height * (trend + noise).clamp(0.08, 0.92);
      pts.add(Offset(x, y));
    }
    return pts;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final List<Offset> pts = _buildPoints(size);

    final Path fillPath = Path()..moveTo(pts.first.dx, size.height);
    for (final p in pts) {
      fillPath.lineTo(p.dx, p.dy);
    }
    fillPath
      ..lineTo(pts.last.dx, size.height)
      ..close();

    canvas.drawPath(
      fillPath,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [kCyan.withOpacity(0.25), kCyan.withOpacity(0.0)],
        ).createShader(Rect.fromLTWH(0, 0, size.width, size.height)),
    );

    final Paint linePaint = Paint()
      ..color = kCyan
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final Path linePath = Path()..moveTo(pts.first.dx, pts.first.dy);
    for (int i = 1; i < pts.length; i++) {
      linePath.lineTo(pts[i].dx, pts[i].dy);
    }
    canvas.drawPath(linePath, linePaint);
    canvas.drawCircle(pts.last, 3.5, Paint()..color = kCyan);
  }

  @override
  bool shouldRepaint(covariant _MiniChartPainter old) => old.seed != seed;
}

// ─── Perspective Grid CustomPainter ──────────────────────────────────────────
// Horizontal lines: quadratic distribution → packed tight at the top (horizon),
// spreading wider toward the bottom — classic 3-D floor perspective.
// Vertical lines: all converge to a vanishing point at the top-center.
class _PerspectiveGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Offset vp = Offset(size.width / 2, 0); // vanishing point

    // ── Horizontal lines (perspective-spaced) ──────────────────────────────
    const int hCount = 14;
    for (int i = 0; i <= hCount; i++) {
      final double t = i / hCount;
      // Quadratic easing: t^1.8 bunches lines near the top
      final double y = size.height * math.pow(t, 1.8);
      // Lines near the horizon are fainter; lines near bottom are bolder
      final double opacity = 0.04 + 0.14 * t;
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        Paint()
          ..color = kGridLine.withOpacity(opacity)
          ..strokeWidth = 0.5 + 0.4 * t,
      );
    }

    // ── Vertical lines converging to vanishing point ───────────────────────
    const int vCount = 12;
    for (int i = 0; i <= vCount; i++) {
      final double bottomX = (i / vCount) * size.width;
      // Opacity: lines near the edges are slightly fainter
      final double edgeFactor =
          1.0 - (((i / vCount) - 0.5).abs() * 0.6);
      canvas.drawLine(
        vp,
        Offset(bottomX, size.height),
        Paint()
          ..color = kGridLine.withOpacity(0.08 * edgeFactor)
          ..strokeWidth = 0.5,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
