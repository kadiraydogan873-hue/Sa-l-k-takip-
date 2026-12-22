import 'dart:math' as math;
import 'package:flutter/material.dart';

String resolveAnimKey(String id, String name) {
  const known = {
    'ex_1', 'ex_2', 'ex_3', 'ex_4', 'ex_5', 'ex_6',
    'ex_7', 'ex_8', 'ex_9', 'ex_10', 'ex_11', 'ex_12',
  };
  if (known.contains(id)) return id;
  final n = name.toLowerCase();
  if (n.contains('kapı') || n.contains('göğüs')) return 'ex_1';
  if (n.contains('havlu') || n.contains('torasik')) return 'ex_2';
  if (n.contains('pelvik') || n.contains('tilt')) return 'ex_3';
  if (n.contains('chin') || n.contains('çene')) return 'ex_4';
  if (n.contains('izometrik') || n.contains('direnç')) return 'ex_5';
  if (n.contains('trapez') || n.contains('yanı')) return 'ex_6';
  if (n.contains('duvar') || n.contains('mele') || n.contains('angel')) return 'ex_7';
  if (n.contains('kürek') || n.contains('scap')) return 'ex_8';
  if (n.contains('dead') || n.contains('bug')) return 'ex_9';
  if (n.contains('köprü') || n.contains('bridge')) return 'ex_10';
  if (n.contains('plank')) return 'ex_11';
  if (n.contains('diyafram') || n.contains('nefes')) return 'ex_12';
  return 'generic';
}

List<String> exerciseStepsFor(String id, String name, String fallbackNote) {
  final key = resolveAnimKey(id, name);
  switch (key) {
    case 'ex_1':
      return [
        'Bir kapı eşiğinde dik dur; kollarını dirsekten 90° büküp ön kollarını kapı çerçevesinin iki yanına yasla.',
        'Bir ayağını yarım adım öne atıp göğsünü nazikçe ileri doğru ver.',
        'Beli çukurlaştırmadan ve omuzları kulaklara çekmeden göğüs önündeki tatlı açılmayı hisset.',
      ];
    case 'ex_2':
      return [
        'Bir banyo havlusunu orta kalınlıkta rulo yapıp yere koy; kürek kemiklerinin alt hizası havluya gelecek şekilde sırtüstü uzan.',
        'Dizlerin bükülü, ayak tabanların yerde olsun (belini rahatlatır).',
        'Kollarını yavaşça iki yana veya başının üstüne doğru açıp derin, sakin nefes al.',
      ];
    case 'ex_3':
      return [
        'Sırtüstü uzan, dizlerini bük ve ayak tabanlarını yere koy.',
        'Nefes verirken göbek deliğini hafifçe içeri çekerek bel boşluğunu nazikçe yere bastır.',
        '3 saniye tut, sonra kalçanı ve belini zorlamadan doğal haline gevşet.',
      ];
    case 'ex_4':
      return [
        'Sırtüstü düz yat (gerekirse başının altına ince katlı havlu koy), gözlerin tavana baksın.',
        'Başını yerden kaldırmadan ve geriye atmadan, gıdı çıkarır gibi çeneni düz bir çizgide nazikçe geriye/aşağıya çek.',
        'Enseye doğru hafif uzama hissinde 6 sn tut, sonra yavaşça bırak. Keskin acı olmamalı.',
      ];
    case 'ex_5':
      return [
        'Dik otur veya ayakta dur; başın tam karşıya baksın.',
        'Avucunu alnına (sonra sağ şakağa, sonra sol şakağa) koy ve başını HİÇ oynatmadan %30 güçle eline karşı nazikçe it.',
        'Boyun kaslarının hafifçe gerildiğini hisset; nefesini tutmadan 10 sn bekle ve gevşet.',
      ];
    case 'ex_6':
      return [
        'Dik otur, sağ elini sandalyenin kenarına veya kalçanın altına hafifçe sabitle (omzun yukarı kalkmasın).',
        'Başını sol kulağın sol omzuna yaklaşacak şekilde yavaşça yana eğ; elinle zorlayarak çekiştirme.',
        'Boyun yanında nazik bir gerilme hissedince bekle, ardından diğer tarafa aynı şekilde uygula.',
      ];
    case 'ex_7':
      return [
        'Sırtını, kalçanı ve mümkünse başını duvara yasla; ayaklarını duvardan 15 cm önde tut ve dizlerini çok hafif bük.',
        'Kollarını dirsekten büküp W harfi gibi duvara yaklaştır.',
        'Belini duvardan ayırmadan kollarını yavaşça yukarı doğru Y şekline kaydır ve tekrar W şekline indir.',
      ];
    case 'ex_8':
      return [
        'Dik otur veya ayakta dur, kolların yanlarda rahat ya da dirsekten 90° bükülü olsun.',
        'Omuzlarını kulaklarına kaldırmadan iki kürek kemiğini arkada ortada bir kalemi sıkıştırır gibi birbirine yaklaştır.',
        '5 saniye tut, göğsün açık kalsın, sonra yavaşça gevşet.',
      ];
    case 'ex_9':
      return [
        'Sırtüstü yat, kollarını tavana uzat; kalça ve dizlerini 90° bükülü (masa pozisyonu) kaldır.',
        'Belini yere tam yapıştır (altta boşluk kalmasın).',
        'Nefes verirken sağ kolunu geriye, sol bacağını ileri yavaşça uzat; merkeze dönüp diğer çaprazla devam et.',
      ];
    case 'ex_10':
      return [
        'Sırtüstü yat, dizler bükülü ve ayaklar kalça genişliğinde yerde olsun.',
        'Topuklarından güç alarak kalçanı omuz-kalça-diz düz bir çizgi olana kadar yavaşça kaldır.',
        'Tepede belini aşırı bükmeden kalçanı 3 sn sık, sonra omurga tek tek yere inecek şekilde bırak.',
      ];
    case 'ex_11':
      return [
        'Yan yat; alt dirseğini tam omzunun altına yerleştir. Dizlerini 90° bükülü tutmak diz eklemini korur.',
        'Kalçanı yerden kaldırarak omuzdan dize düz bir hat oluştur; üst elin belinde veya yukarıda olabilir.',
        'Sağ ve sol tarafı mutlaka eşit sürede uygula.',
      ];
    case 'ex_12':
      return [
        'Sırtüstü yat, dizlerin bükülü olsun; bir elini göğsüne, diğer elini karnına koy.',
        '4 saniyede burundan nefes al: göğsündeki el neredeyse sabit kalsın, karnındaki el yavaşça yükselsin.',
        '6 saniyede dudaklarını hafif büzerek nefesi yavaşça ver; omuz ve boyun kaslarının gevşediğini hisset.',
      ];
    default:
      return [
        if (fallbackNote.isNotEmpty) fallbackNote,
        'Hareketi dik duruşta, kontrollü hızda ve nefesini tutmadan uygula.',
        'Keskin ağrı, baş dönmesi veya kollara yayılan uyuşma hissedersen hareketi hemen durdur.',
      ];
  }
}

String _phaseCue(String key, double t) {
  switch (key) {
    case 'ex_1':
      if (t < 0.35) return 'Göğsü nazikçe öne ver';
      if (t < 0.65) return 'Göğüs açık — nefes al';
      return 'Yavaşça başlangıca dön';
    case 'ex_2':
      if (t < 0.35) return 'Kolları geriye aç, sırtı gevşet';
      if (t < 0.65) return 'Havlu üstünde açık tut';
      return 'Yavaşça kolları indir';
    case 'ex_3':
      if (t < 0.35) return 'Bel boşluğunu yere bastır';
      if (t < 0.65) return 'Düz pozisyonda tut';
      return 'Belini nazikçe gevşet';
    case 'ex_4':
      if (t < 0.35) return 'Çeneyi düz geriye çek';
      if (t < 0.65) return 'Gıdı çıkarır gibi tut';
      return 'Yavaşça gevşet';
    case 'ex_5':
      if (t < 0.35) return 'Eline %30 güçle nazikçe it';
      if (t < 0.65) return 'Başı kıpırdatmadan tut';
      return 'Baskıyı bırak ve gevşe';
    case 'ex_6':
      return t < 0.5 ? 'Nazikçe sağa eğ (sol omuz aşağıda)' : 'Nazikçe sola eğ (sağ omuz aşağıda)';
    case 'ex_7':
      if (t < 0.35) return 'Kolları duvarda Y şekline kaydır';
      if (t < 0.65) return 'Yukarıda kontrolle tut';
      return 'Yavaşça W şekline indir';
    case 'ex_8':
      if (t < 0.35) return 'Kürek kemiklerini arkada yaklaştır';
      if (t < 0.65) return 'Omuzlar aşağıda tut';
      return 'Yavaşça serbest bırak';
    case 'ex_9':
      return t < 0.5 ? 'Sağ kol + sol bacak uzat (bel yerde)' : 'Sol kol + sağ bacak uzat (bel yerde)';
    case 'ex_10':
      if (t < 0.35) return 'Kalçayı kontrollü kaldır';
      if (t < 0.65) return 'Düz hatta kalçayı sık';
      return 'Omurgayı yavaşça yere indir';
    case 'ex_11':
      if (t < 0.35) return 'Kalçayı yerden düz hatta kaldır';
      if (t < 0.65) return 'Gövde düz — dengede tut';
      return 'Yavaşça yere in';
    case 'ex_12':
      return t < 0.4 ? 'Burundan karına nefes al (4 sn)' : 'Yavaşça nefes ver (6 sn)';
    default:
      return t < 0.5 ? 'Kontrollü hareket et' : 'Yavaşça başlangıca dön';
  }
}

void showExerciseGuideSheet(
  BuildContext context, {
  required String id,
  required String name,
  required String category,
  required String spec,
  required String notes,
}) {
  final steps = exerciseStepsFor(id, name, notes);
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: const Color(0xFF1E293B),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
    ),
    builder: (ctx) => SafeArea(
      top: false,
      child: DraggableScrollableSheet(
        initialChildSize: 0.78,
        minChildSize: 0.55,
        maxChildSize: 0.92,
        expand: false,
        builder: (ctx, scrollCtrl) => ListView(
        controller: scrollCtrl,
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
        children: [
          Center(
            child: Container(
              width: 42,
              height: 4,
              decoration: BoxDecoration(
                color: const Color(0xFF64748B),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(category, style: const TextStyle(color: Color(0xFF2DD4BF), fontSize: 12, fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          Text(name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(spec, style: const TextStyle(fontSize: 13, color: Color(0xFF94A3B8))),
          const SizedBox(height: 14),
          ExerciseAnimationCard(
            exerciseId: id,
            exerciseName: name,
            height: 210,
          ),
          const SizedBox(height: 18),
          const Text('Adım Adım Nasıl Yapılır?', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          ...steps.asMap().entries.map((entry) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 24,
                      height: 24,
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                        color: Color(0xFF0F766E),
                        shape: BoxShape.circle,
                      ),
                      child: Text('${entry.key + 1}', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(entry.value, style: const TextStyle(fontSize: 14, height: 1.4, color: Color(0xFFE2E8F0))),
                    ),
                  ],
                ),
              )),
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color.fromRGBO(245, 158, 11, 0.14),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color.fromRGBO(245, 158, 11, 0.4)),
            ),
            child: const Row(
              children: [
                Icon(Icons.shield_outlined, color: Color(0xFFF59E0B), size: 20),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Ağrısız aralıkta uygula. Keskin acı, baş dönmesi veya kollara yayılan uyuşma olursa hareketi bırak.',
                    style: TextStyle(fontSize: 12, color: Color(0xFFFDE68A)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
    ),
  );
}

class ExerciseAnimationCard extends StatefulWidget {
  final String exerciseId;
  final String exerciseName;
  final double height;
  final bool compact;

  const ExerciseAnimationCard({
    super.key,
    required this.exerciseId,
    required this.exerciseName,
    this.height = 175,
    this.compact = false,
  });

  @override
  State<ExerciseAnimationCard> createState() => _ExerciseAnimationCardState();
}

class _ExerciseAnimationCardState extends State<ExerciseAnimationCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  bool _slowMode = true;
  bool _paused = false;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 4400),
    )..repeat();
  }

  @override
  void didUpdateWidget(covariant ExerciseAnimationCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.exerciseId != widget.exerciseId || oldWidget.exerciseName != widget.exerciseName) {
      if (!_paused) {
        _ctrl.reset();
        _ctrl.repeat();
      }
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _toggleSpeed() {
    setState(() {
      _slowMode = !_slowMode;
      _ctrl.duration = Duration(milliseconds: _slowMode ? 4400 : 2600);
      if (!_paused) _ctrl.repeat();
    });
  }

  void _togglePause() {
    setState(() {
      _paused = !_paused;
      if (_paused) {
        _ctrl.stop();
      } else {
        _ctrl.repeat();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final animKey = resolveAnimKey(widget.exerciseId, widget.exerciseName);

    return Container(
      height: widget.height,
      width: widget.compact ? widget.height : double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFF0B1220),
        borderRadius: BorderRadius.circular(widget.compact ? 12 : 16),
        border: Border.all(color: const Color(0xFF334155)),
      ),
      clipBehavior: Clip.antiAlias,
      child: AnimatedBuilder(
        animation: _ctrl,
        builder: (ctx, _) {
          final t = _ctrl.value;
          return Stack(
            children: [
              Positioned.fill(
                child: Padding(
                  padding: EdgeInsets.only(bottom: widget.compact ? 0 : 26),
                  child: CustomPaint(
                    painter: _ExercisePainter(animKey: animKey, progress: t),
                  ),
                ),
              ),
              if (!widget.compact) ...[
                Positioned(
                  top: 8,
                  right: 8,
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: _toggleSpeed,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color.fromRGBO(30, 41, 59, 0.9),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: const Color(0xFF475569)),
                          ),
                          child: Text(
                            _slowMode ? '0.6x Yavaş' : '1.0x Normal',
                            style: const TextStyle(fontSize: 11, color: Color(0xFFCBD5E1)),
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      GestureDetector(
                        onTap: _togglePause,
                        child: Container(
                          padding: const EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            color: const Color.fromRGBO(30, 41, 59, 0.9),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: const Color(0xFF475569)),
                          ),
                          child: Icon(
                            _paused ? Icons.play_arrow : Icons.pause,
                            size: 14,
                            color: const Color(0xFF2DD4BF),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    color: const Color.fromRGBO(15, 23, 42, 0.92),
                    child: Row(
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: Color(0xFF14B8A6),
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            _phaseCue(animKey, t),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF2DD4BF),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}

// ===================== VEKTOR ANIMASYON CIZICISI =====================

class _ExercisePainter extends CustomPainter {
  final String animKey;
  final double progress;

  _ExercisePainter({required this.animKey, required this.progress});

  static const _bodyColor = Color(0xFFE2E8F0);
  static const _accentColor = Color(0xFF2DD4BF);
  static const _warnColor = Color(0xFFF59E0B);
  static const _dimColor = Color(0xFF475569);
  static const _backLimbColor = Color(0xFF64748B);

  double _holdCurve(double t) {
    if (t < 0.35) {
      final u = t / 0.35;
      return 0.5 - 0.5 * math.cos(math.pi * u);
    } else if (t < 0.65) {
      return 1.0;
    } else if (t < 0.92) {
      final u = (t - 0.65) / 0.27;
      return 0.5 + 0.5 * math.cos(math.pi * u);
    }
    return 0.0;
  }

  void _line(Canvas c, Offset a, Offset b, double w, Color color) {
    final p = Paint()
      ..color = color
      ..strokeWidth = w
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    c.drawLine(a, b, p);
  }

  void _head(Canvas c, Offset center, double r, {Color color = _bodyColor}) {
    c.drawCircle(center, r, Paint()..color = const Color(0xFF1E293B));
    c.drawCircle(
      center,
      r,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = math.max(2.0, r * 0.22),
    );
  }

  void _floor(Canvas c, Size s, double y) {
    _line(c, Offset(s.width * 0.08, y), Offset(s.width * 0.92, y), 2.2, _dimColor);
  }

  void _arrow(Canvas c, Offset from, Offset to, Color color, double u) {
    final sw = math.max(1.8, u * 0.018);
    _line(c, from, to, sw, color);
    final ang = math.atan2(to.dy - from.dy, to.dx - from.dx);
    final len = u * 0.065;
    final p1 = Offset(to.dx - len * math.cos(ang - 0.55), to.dy - len * math.sin(ang - 0.55));
    final p2 = Offset(to.dx - len * math.cos(ang + 0.55), to.dy - len * math.sin(ang + 0.55));
    _line(c, to, p1, sw, color);
    _line(c, to, p2, sw, color);
  }

  @override
  void paint(Canvas canvas, Size size) {
    switch (animKey) {
      case 'ex_1':
        _drawDoorway(canvas, size);
      case 'ex_2':
        _drawTowelRoll(canvas, size);
      case 'ex_3':
        _drawPelvicTilt(canvas, size);
      case 'ex_4':
        _drawChinTuck(canvas, size);
      case 'ex_5':
        _drawIsometricNeck(canvas, size);
      case 'ex_6':
        _drawTrapStretch(canvas, size);
      case 'ex_7':
        _drawWallAngels(canvas, size);
      case 'ex_8':
        _drawScapula(canvas, size);
      case 'ex_9':
        _drawDeadBug(canvas, size);
      case 'ex_10':
        _drawBridge(canvas, size);
      case 'ex_11':
        _drawSidePlank(canvas, size);
      case 'ex_12':
        _drawBreathing(canvas, size);
      default:
        _drawGeneric(canvas, size);
    }
  }

  // 1. Kapı Eşiği Göğüs Açma
  void _drawDoorway(Canvas c, Size s) {
    final u = math.min(s.width, s.height);
    final cx = s.width * 0.5;
    final floorY = s.height * 0.88;
    final p = _holdCurve(progress);
    final sw = u * 0.042;

    _floor(c, s, floorY);
    // Kapı çerçevesi (yan görünüm direği)
    final frameX = cx + u * 0.08;
    _line(c, Offset(frameX, s.height * 0.1), Offset(frameX, floorY), u * 0.045, _dimColor);

    final shift = p * u * 0.11;
    final hip = Offset(cx - u * 0.08 + shift * 0.7, floorY - u * 0.34);
    final shoulder = Offset(cx - u * 0.07 + shift, floorY - u * 0.62);
    final head = Offset(shoulder.dx + u * 0.01, shoulder.dy - u * 0.12);

    // Bacaklar (yarım adım önde)
    _line(c, hip, Offset(cx - u * 0.18, floorY), sw, _backLimbColor);
    _line(c, hip, Offset(cx + u * 0.07, floorY), sw, _bodyColor);
    // Gövde
    _line(c, hip, shoulder, sw * 1.15, _bodyColor);
    // Kol kapı direğinde sabit
    final elbow = Offset(frameX - u * 0.02, shoulder.dy + u * 0.02);
    final hand = Offset(frameX - u * 0.02, shoulder.dy - u * 0.2);
    _line(c, shoulder, elbow, sw * 0.9, _accentColor);
    _line(c, elbow, hand, sw * 0.9, _accentColor);
    _head(c, head, u * 0.075);

    // Göğüs açılma oku
    _arrow(
      c,
      Offset(shoulder.dx + u * 0.08, shoulder.dy + u * 0.06),
      Offset(shoulder.dx + u * 0.24, shoulder.dy + u * 0.06),
      _accentColor,
      u,
    );
  }

  // 2. Havlu Rulosu Torasik Açma
  void _drawTowelRoll(Canvas c, Size s) {
    final u = math.min(s.width, s.height);
    final cx = s.width * 0.5;
    final floorY = s.height * 0.78;
    final p = _holdCurve(progress);
    final sw = u * 0.044;

    _floor(c, s, floorY);
    // Havlu rulosu
    final towelCenter = Offset(cx - u * 0.13, floorY - u * 0.055);
    c.drawCircle(towelCenter, u * 0.055, Paint()..color = _warnColor);

    final hip = Offset(cx + u * 0.12, floorY - u * 0.04);
    final knee = Offset(cx + u * 0.26, floorY - u * 0.24);
    final foot = Offset(cx + u * 0.36, floorY - u * 0.02);
    final midBack = Offset(towelCenter.dx, towelCenter.dy - u * 0.06 - p * u * 0.02);
    final shoulder = Offset(cx - u * 0.25, floorY - u * 0.12 + p * u * 0.02);
    final head = Offset(shoulder.dx - u * 0.11, shoulder.dy + u * 0.02);

    _line(c, hip, knee, sw, _bodyColor);
    _line(c, knee, foot, sw, _bodyColor);
    _line(c, hip, midBack, sw * 1.1, _bodyColor);
    _line(c, midBack, shoulder, sw * 1.1, _bodyColor);

    // Kollar yavaşça başın üstüne açılır
    final armStart = Offset(shoulder.dx + u * 0.05, shoulder.dy - u * 0.25);
    final armEnd = Offset(shoulder.dx - u * 0.22, shoulder.dy - u * 0.16);
    final hand = Offset.lerp(armStart, armEnd, p)!;
    _line(c, shoulder, hand, sw * 0.85, _accentColor);
    _head(c, head, u * 0.072);

    // Açılma oku
    _arrow(c, Offset(shoulder.dx, shoulder.dy - u * 0.28), Offset(shoulder.dx - u * 0.16, shoulder.dy - u * 0.24), _accentColor, u);
  }

  // 3. Pelvik Tilt (Bel Rahatlatma)
  void _drawPelvicTilt(Canvas c, Size s) {
    final u = math.min(s.width, s.height);
    final cx = s.width * 0.5;
    final floorY = s.height * 0.78;
    final p = _holdCurve(progress);
    final sw = u * 0.044;

    _floor(c, s, floorY);
    final shoulder = Offset(cx - u * 0.30, floorY - u * 0.06);
    final head = Offset(shoulder.dx - u * 0.11, floorY - u * 0.08);
    final hip = Offset(cx + u * 0.08, floorY - u * 0.05);
    final knee = Offset(cx + u * 0.23, floorY - u * 0.26);
    final foot = Offset(cx + u * 0.35, floorY - u * 0.02);

    // Bel boşluğu p=0 iken yukarıda, p=1 iken yere tam yapışır
    final lumbarY = floorY - u * 0.045 - (1 - p) * u * 0.075;
    final lumbarCtrl = Offset(cx - u * 0.08, lumbarY);

    // Bel altı vurgu
    if (p > 0.5) {
      c.drawCircle(
        Offset(cx - u * 0.08, floorY - u * 0.03),
        u * 0.09,
        Paint()..color = const Color.fromRGBO(20, 184, 166, 0.25),
      );
    }

    final spine = Path()
      ..moveTo(shoulder.dx, shoulder.dy)
      ..quadraticBezierTo(lumbarCtrl.dx, lumbarCtrl.dy, hip.dx, hip.dy);
    c.drawPath(
      spine,
      Paint()
        ..color = p > 0.6 ? _accentColor : _bodyColor
        ..strokeWidth = sw * 1.15
        ..strokeCap = StrokeCap.round
        ..style = PaintingStyle.stroke,
    );

    _line(c, hip, knee, sw, _bodyColor);
    _line(c, knee, foot, sw, _bodyColor);
    _head(c, head, u * 0.072);

    // Beli yere bastırma oku
    _arrow(
      c,
      Offset(cx - u * 0.08, floorY - u * 0.30),
      Offset(cx - u * 0.08, floorY - u * 0.14),
      _accentColor,
      u,
    );
  }

  // 4. Sırtüstü Chin Tuck (Yakın Çekim Boyun & Baş Profili)
  void _drawChinTuck(Canvas c, Size s) {
    final u = math.min(s.width, s.height);
    final cx = s.width * 0.5;
    final floorY = s.height * 0.80;
    final p = _holdCurve(progress);
    final sw = u * 0.05;

    _floor(c, s, floorY);

    // Sırt ve omuz yerde sabit (sağda)
    final upperBack = Offset(cx + u * 0.38, floorY - u * 0.06);
    final shoulder = Offset(cx + u * 0.14, floorY - u * 0.07);
    _line(c, upperBack, shoulder, sw * 1.4, _bodyColor);

    // Boyun omuru hattı (p=0 iken hafif kemerli/önde, p=1 iken yere doğru uzar)
    final neckMid = Offset(cx - u * 0.02, floorY - u * 0.15 + p * u * 0.06);
    final headBase = Offset(cx - u * 0.18, floorY - u * 0.16 + p * u * 0.04);

    final neckPath = Path()
      ..moveTo(shoulder.dx, shoulder.dy)
      ..quadraticBezierTo(neckMid.dx, neckMid.dy, headBase.dx, headBase.dy);
    c.drawPath(
      neckPath,
      Paint()
        ..color = _accentColor
        ..strokeWidth = sw * 1.1
        ..strokeCap = StrokeCap.round
        ..style = PaintingStyle.stroke,
    );

    // Baş (yüz tavana bakıyor, çene sağa/boğaza doğru düz çekiliyor)
    final headCenter = Offset(headBase.dx - u * 0.05, floorY - u * 0.22);
    final headR = u * 0.14;
    _head(c, headCenter, headR);

    // Çene/burun yön göstergesi (tavana dönük, hafifçe göğse doğru düz çekilir)
    final chinStart = Offset(headCenter.dx + headR * 0.85, headCenter.dy - headR * 0.35);
    final chinPos = Offset(chinStart.dx + p * u * 0.04, chinStart.dy + p * u * 0.09);
    c.drawCircle(chinPos, u * 0.032, Paint()..color = _accentColor);

    // Düz geriye/aşağıya çekiş oku
    _arrow(
      c,
      Offset(chinPos.dx + u * 0.04, chinPos.dy - u * 0.16),
      Offset(chinPos.dx + u * 0.04, chinPos.dy - u * 0.02),
      _accentColor,
      u,
    );
  }

  // 5. İzometrik Boyun Direnci
  void _drawIsometricNeck(Canvas c, Size s) {
    final u = math.min(s.width, s.height);
    final cx = s.width * 0.5;
    final p = _holdCurve(progress);
    final sw = u * 0.048;

    final hip = Offset(cx, s.height * 0.86);
    final shoulderC = Offset(cx, s.height * 0.50);
    final head = Offset(cx, s.height * 0.28);

    // Omuzlar ve gövde (tam dik ve sabit!)
    _line(c, hip, shoulderC, sw * 1.2, _bodyColor);
    _line(c, Offset(cx - u * 0.20, shoulderC.dy), Offset(cx + u * 0.20, shoulderC.dy), sw, _bodyColor);
    _line(c, shoulderC, Offset(head.dx, head.dy + u * 0.11), sw * 0.9, _bodyColor);
    _head(c, head, u * 0.11);

    // Sağ kol yukarı kalkıp şakağa/baş yanına dayanır
    final rShoulder = Offset(cx + u * 0.20, shoulderC.dy);
    final elbow = Offset(cx + u * 0.30, s.height * 0.44);
    final hand = Offset(head.dx + u * 0.13, head.dy);
    _line(c, rShoulder, elbow, sw * 0.85, _accentColor);
    _line(c, elbow, hand, sw * 0.85, _accentColor);

    // Nabız gibi hafif izometrik direnç halkası (baş kıpırdamıyor)
    if (p > 0.15) {
      c.drawCircle(
        hand,
        u * (0.04 + p * 0.06),
        Paint()
          ..color = Color.fromRGBO(45, 212, 191, (1 - p * 0.5) * 0.7)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.2,
      );
      _arrow(c, Offset(hand.dx + u * 0.14, hand.dy), Offset(hand.dx + u * 0.03, hand.dy), _accentColor, u);
      _arrow(c, Offset(head.dx - u * 0.02, head.dy), Offset(head.dx + u * 0.08, head.dy), _warnColor, u);
    }
  }

  // 6. Üst Trapez & Boyun Yanı Esnetme
  void _drawTrapStretch(Canvas c, Size s) {
    final u = math.min(s.width, s.height);
    final cx = s.width * 0.5;
    final sw = u * 0.048;

    final isRight = progress < 0.5;
    final localT = isRight ? progress * 2 : (progress - 0.5) * 2;
    final p = _holdCurve(localT);
    final dir = isRight ? 1.0 : -1.0;

    final hip = Offset(cx, s.height * 0.88);
    final shoulderC = Offset(cx, s.height * 0.54);
    final lShoulder = Offset(cx - u * 0.21, shoulderC.dy + (isRight ? p * u * 0.03 : 0));
    final rShoulder = Offset(cx + u * 0.21, shoulderC.dy + (!isRight ? p * u * 0.03 : 0));

    _line(c, hip, shoulderC, sw * 1.2, _bodyColor);
    _line(c, lShoulder, rShoulder, sw, _bodyColor);
    _line(c, lShoulder, Offset(lShoulder.dx - u * 0.04, s.height * 0.82), sw * 0.85, _bodyColor);
    _line(c, rShoulder, Offset(rShoulder.dx + u * 0.04, s.height * 0.82), sw * 0.85, _bodyColor);

    // Boyun nazikçe yana eğilir
    final head = Offset(cx + dir * p * u * 0.12, s.height * 0.29 + p * u * 0.03);
    _line(c, shoulderC, head, sw * 0.95, _accentColor);
    _head(c, head, u * 0.11);

    // Karşı omzu aşağıda tut oku
    final oppShoulder = isRight ? lShoulder : rShoulder;
    _arrow(
      c,
      Offset(oppShoulder.dx - dir * u * 0.06, oppShoulder.dy - u * 0.06),
      Offset(oppShoulder.dx - dir * u * 0.06, oppShoulder.dy + u * 0.12),
      _warnColor,
      u,
    );
  }

  // 7. Duvar Meleği (Wall Angels: W -> Y)
  void _drawWallAngels(Canvas c, Size s) {
    final u = math.min(s.width, s.height);
    final cx = s.width * 0.5;
    final p = _holdCurve(progress);
    final sw = u * 0.044;

    // Arka duvar çizgileri
    for (int i = 1; i <= 3; i++) {
      final y = s.height * (0.22 * i);
      _line(c, Offset(s.width * 0.15, y), Offset(s.width * 0.85, y), 1, const Color(0xFF1E293B));
    }

    final hip = Offset(cx, s.height * 0.80);
    final shoulderC = Offset(cx, s.height * 0.48);
    final lSh = Offset(cx - u * 0.16, shoulderC.dy);
    final rSh = Offset(cx + u * 0.16, shoulderC.dy);
    final head = Offset(cx, s.height * 0.30);

    _line(c, hip, shoulderC, sw * 1.15, _bodyColor);
    _line(c, lSh, rSh, sw, _bodyColor);
    _head(c, head, u * 0.095);

    // W pozisyonundan Y pozisyonuna kayış
    final lElbow = Offset.lerp(Offset(cx - u * 0.27, shoulderC.dy + u * 0.10), Offset(cx - u * 0.26, shoulderC.dy - u * 0.14), p)!;
    final lHand = Offset.lerp(Offset(cx - u * 0.30, shoulderC.dy - u * 0.08), Offset(cx - u * 0.34, shoulderC.dy - u * 0.34), p)!;
    final rElbow = Offset.lerp(Offset(cx + u * 0.27, shoulderC.dy + u * 0.10), Offset(cx + u * 0.26, shoulderC.dy - u * 0.14), p)!;
    final rHand = Offset.lerp(Offset(cx + u * 0.30, shoulderC.dy - u * 0.08), Offset(cx + u * 0.34, shoulderC.dy - u * 0.34), p)!;

    _line(c, lSh, lElbow, sw * 0.85, _accentColor);
    _line(c, lElbow, lHand, sw * 0.85, _accentColor);
    _line(c, rSh, rElbow, sw * 0.85, _accentColor);
    _line(c, rElbow, rHand, sw * 0.85, _accentColor);
  }

  // 8. Kürek Kemiği Sıkıştırma (Arkadan Görünüm)
  void _drawScapula(Canvas c, Size s) {
    final u = math.min(s.width, s.height);
    final cx = s.width * 0.5;
    final p = _holdCurve(progress);
    final sw = u * 0.045;

    final top = s.height * 0.42;
    final bottom = s.height * 0.86;
    final head = Offset(cx, s.height * 0.23);

    // Sırt silueti (arkadan)
    final torso = RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset(cx, (top + bottom) / 2), width: u * 0.46, height: bottom - top),
      Radius.circular(u * 0.12),
    );
    c.drawRRect(
      torso,
      Paint()
        ..color = const Color(0xFF1E293B)
        ..style = PaintingStyle.fill,
    );
    c.drawRRect(
      torso,
      Paint()
        ..color = _bodyColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.4,
    );
    // Omurga orta çizgisi
    _line(c, Offset(cx, top + u * 0.04), Offset(cx, bottom - u * 0.04), 2.0, _dimColor);
    _head(c, head, u * 0.10);

    // İki kürek kemiği içe doğru yaklaşır
    final gap = u * (0.13 - p * 0.065);
    final scapY = top + u * 0.17;
    final lScap = Rect.fromCenter(center: Offset(cx - gap, scapY), width: u * 0.10, height: u * 0.18);
    final rScap = Rect.fromCenter(center: Offset(cx + gap, scapY), width: u * 0.10, height: u * 0.18);
    final scapPaint = Paint()..color = Color.fromRGBO(45, 212, 191, 0.35 + p * 0.55);
    c.drawOval(lScap, scapPaint);
    c.drawOval(rScap, scapPaint);

    // İçe sıkıştırma okları
    _arrow(c, Offset(cx - u * 0.32, scapY), Offset(cx - u * 0.20, scapY), _accentColor, u);
    _arrow(c, Offset(cx + u * 0.32, scapY), Offset(cx + u * 0.20, scapY), _accentColor, u);
  }

  // 9. Dead Bug (Simetrik Core)
  void _drawDeadBug(Canvas c, Size s) {
    final u = math.min(s.width, s.height);
    final cx = s.width * 0.5;
    final floorY = s.height * 0.80;
    final sw = u * 0.042;

    final isFirst = progress < 0.5;
    final p = _holdCurve(isFirst ? progress * 2 : (progress - 0.5) * 2);

    _floor(c, s, floorY);
    final shoulder = Offset(cx - u * 0.16, floorY - u * 0.06);
    final head = Offset(shoulder.dx - u * 0.11, floorY - u * 0.08);
    final hip = Offset(cx + u * 0.14, floorY - u * 0.06);

    // Belin yere sabitlendiğini gösteren yeşil/teal hat
    _line(c, Offset(shoulder.dx + u * 0.05, floorY - u * 0.02), Offset(hip.dx - u * 0.02, floorY - u * 0.02), 3.5, const Color(0xFF22C55E));

    // Gövde
    _line(c, shoulder, hip, sw * 1.15, _bodyColor);
    _head(c, head, u * 0.072);

    // Sabit kol & bacak (arka katman)
    final armUp = Offset(shoulder.dx, shoulder.dy - u * 0.32);
    final kneeUp = Offset(hip.dx, hip.dy - u * 0.24);
    final footBent = Offset(hip.dx + u * 0.20, hip.dy - u * 0.24);
    _line(c, shoulder, armUp, sw * 0.78, _backLimbColor);
    _line(c, hip, kneeUp, sw * 0.85, _backLimbColor);
    _line(c, kneeUp, footBent, sw * 0.85, _backLimbColor);

    // Hareketli ters kol & ters bacak (ön katman, parlak)
    final activeHand = Offset.lerp(armUp, Offset(shoulder.dx - u * 0.28, shoulder.dy - u * 0.08), p)!;
    final activeKnee = Offset.lerp(kneeUp, Offset(hip.dx + u * 0.20, hip.dy - u * 0.08), p)!;
    final activeFoot = Offset.lerp(footBent, Offset(hip.dx + u * 0.40, hip.dy - u * 0.06), p)!;
    final activeColor = isFirst ? _accentColor : const Color(0xFF38BDF8);

    _line(c, shoulder, activeHand, sw * 0.85, activeColor);
    _line(c, hip, activeKnee, sw * 0.92, activeColor);
    _line(c, activeKnee, activeFoot, sw * 0.92, activeColor);
  }

  // 10. Köprü (Glute Bridge)
  void _drawBridge(Canvas c, Size s) {
    final u = math.min(s.width, s.height);
    final cx = s.width * 0.5;
    final floorY = s.height * 0.80;
    final p = _holdCurve(progress);
    final sw = u * 0.044;

    _floor(c, s, floorY);
    final shoulder = Offset(cx - u * 0.26, floorY - u * 0.06);
    final head = Offset(shoulder.dx - u * 0.11, floorY - u * 0.08);
    final foot = Offset(cx + u * 0.32, floorY - u * 0.02);
    final knee = Offset(cx + u * 0.24, floorY - u * 0.26);
    final hip = Offset.lerp(
      Offset(cx + u * 0.06, floorY - u * 0.06),
      Offset(cx + u * 0.04, floorY - u * 0.23),
      p,
    )!;

    // Düz hiza çizgisi (tepedeyken)
    if (p > 0.7) {
      c.drawCircle(hip, u * 0.08, Paint()..color = const Color.fromRGBO(20, 184, 166, 0.28));
    }

    _line(c, shoulder, hip, sw * 1.15, p > 0.5 ? _accentColor : _bodyColor);
    _line(c, hip, knee, sw, _bodyColor);
    _line(c, knee, foot, sw, _bodyColor);
    _line(c, shoulder, Offset(cx + u * 0.02, floorY - u * 0.03), sw * 0.75, _backLimbColor);
    _head(c, head, u * 0.072);

    _arrow(c, Offset(hip.dx, hip.dy - u * 0.06), Offset(hip.dx, hip.dy - u * 0.20), _accentColor, u);
  }

  // 11. Yan Plank (Diz Bükülü — Diz Dostu)
  void _drawSidePlank(Canvas c, Size s) {
    final u = math.min(s.width, s.height);
    final cx = s.width * 0.5;
    final floorY = s.height * 0.80;
    final p = _holdCurve(progress);
    final sw = u * 0.044;

    _floor(c, s, floorY);
    final elbow = Offset(cx - u * 0.24, floorY - u * 0.03);
    final forearmEnd = Offset(cx - u * 0.12, floorY - u * 0.03);
    final knee = Offset(cx + u * 0.28, floorY - u * 0.04);

    final shoulder = Offset(cx - u * 0.23, floorY - u * 0.24 - p * u * 0.05);
    final hip = Offset.lerp(
      Offset(cx + u * 0.03, floorY - u * 0.06),
      Offset(cx + u * 0.03, floorY - u * 0.20),
      p,
    )!;
    final head = Offset(shoulder.dx - u * 0.12, shoulder.dy - u * 0.04);

    // Alt ön kol destek
    _line(c, elbow, forearmEnd, sw * 0.85, _bodyColor);
    _line(c, shoulder, elbow, sw * 0.85, _bodyColor);
    // Gövde & bacak düz hattı
    _line(c, shoulder, hip, sw * 1.15, p > 0.5 ? _accentColor : _bodyColor);
    _line(c, hip, knee, sw, _bodyColor);
    // Üst kol yukarı
    _line(c, shoulder, Offset(shoulder.dx + u * 0.02, shoulder.dy - u * 0.22), sw * 0.8, _accentColor);
    _head(c, head, u * 0.074);

    _arrow(c, Offset(hip.dx, hip.dy + u * 0.10), Offset(hip.dx, hip.dy - u * 0.06), _accentColor, u);
  }

  // 12. Diyafram Nefesi Soğuma
  void _drawBreathing(Canvas c, Size s) {
    final u = math.min(s.width, s.height);
    final cx = s.width * 0.5;
    final floorY = s.height * 0.78;
    final sw = u * 0.044;

    final breath = progress < 0.4
        ? 0.5 - 0.5 * math.cos(math.pi * (progress / 0.4))
        : 0.5 + 0.5 * math.cos(math.pi * ((progress - 0.4) / 0.6));

    _floor(c, s, floorY);
    final shoulder = Offset(cx - u * 0.28, floorY - u * 0.06);
    final head = Offset(shoulder.dx - u * 0.11, floorY - u * 0.08);
    final hip = Offset(cx + u * 0.08, floorY - u * 0.06);
    final knee = Offset(cx + u * 0.23, floorY - u * 0.26);
    final foot = Offset(cx + u * 0.35, floorY - u * 0.02);

    // Karın yumuşak yükselip iner
    final belly = Offset(cx - u * 0.06, floorY - u * 0.11 - breath * u * 0.08);

    // Nefes dalga halkaları
    for (int i = 1; i <= 2; i++) {
      c.drawCircle(
        Offset(belly.dx, belly.dy - u * 0.06),
        u * (0.06 + breath * 0.12 * i),
        Paint()
          ..color = Color.fromRGBO(45, 212, 191, (0.38 / i) * (0.3 + breath * 0.7))
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.0,
      );
    }

    final torso = Path()
      ..moveTo(shoulder.dx, shoulder.dy)
      ..quadraticBezierTo(belly.dx, belly.dy, hip.dx, hip.dy);
    c.drawPath(
      torso,
      Paint()
        ..color = _accentColor
        ..strokeWidth = sw * 1.2
        ..strokeCap = StrokeCap.round
        ..style = PaintingStyle.stroke,
    );
    _line(c, hip, knee, sw, _bodyColor);
    _line(c, knee, foot, sw, _bodyColor);
    _head(c, head, u * 0.072);
  }

  // Özel eklenen hareketler için genel duruş animasyonu
  void _drawGeneric(Canvas c, Size s) {
    final u = math.min(s.width, s.height);
    final cx = s.width * 0.5;
    final p = _holdCurve(progress);
    final sw = u * 0.044;

    final hip = Offset(cx, s.height * 0.78);
    final shoulder = Offset(cx, s.height * 0.46 - p * u * 0.04);
    final head = Offset(cx, shoulder.dy - u * 0.15);

    _line(c, hip, shoulder, sw * 1.15, _bodyColor);
    _line(c, Offset(cx - u * 0.16, shoulder.dy), Offset(cx + u * 0.16, shoulder.dy), sw, _accentColor);
    _head(c, head, u * 0.095);
    _arrow(c, Offset(cx, head.dy - u * 0.12), Offset(cx, head.dy - u * 0.24), _accentColor, u);
  }

  @override
  bool shouldRepaint(covariant _ExercisePainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.animKey != animKey;
}
