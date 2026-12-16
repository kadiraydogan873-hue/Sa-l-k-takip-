importimport 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'exercise_animations.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const OmurgaTakipApp());
}

class OmurgaTakipApp extends StatelessWidget {
  const OmurgaTakipApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Omurga Takip',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF14B8A6),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF0F172A),
      ),
      home: const HomeShell(),
    );
  }
}

// ===================== VERI MODELLERI =====================

class ExerciseItem {
  String id;
  String name;
  String category;
  int sets;
  int reps;
  int holdSeconds;
  int restSeconds;
  String notes;

  ExerciseItem({
    required this.id,
    required this.name,
    required this.category,
    required this.sets,
    required this.reps,
    required this.holdSeconds,
    required this.restSeconds,
    required this.notes,
  });

  String get specLabel => holdSeconds > 0
      ? '$sets set × $reps tek. • $holdSeconds sn tut • $restSeconds sn dinlen'
      : '$sets set × $reps tekrar • $restSeconds sn dinlen';

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'category': category,
        'sets': sets,
        'reps': reps,
        'holdSeconds': holdSeconds,
        'restSeconds': restSeconds,
        'notes': notes,
      };

  factory ExerciseItem.fromJson(Map<String, dynamic> j) => ExerciseItem(
        id: j['id']?.toString() ?? DateTime.now().microsecondsSinceEpoch.toString(),
        name: j['name']?.toString() ?? 'Hareket',
        category: j['category']?.toString() ?? 'Genel',
        sets: (j['sets'] as num?)?.toInt() ?? 3,
        reps: (j['reps'] as num?)?.toInt() ?? 10,
        holdSeconds: (j['holdSeconds'] as num?)?.toInt() ?? 0,
        restSeconds: (j['restSeconds'] as num?)?.toInt() ?? 20,
        notes: j['notes']?.toString() ?? '',
      );
}

class PainLog {
  String id;
  String dateIso;
  String timeOfDay;
  int neck;
  int upperBack;
  int lowerBack;
  int knee;
  double sittingHours;
  String note;

  PainLog({
    required this.id,
    required this.dateIso,
    required this.timeOfDay,
    required this.neck,
    required this.upperBack,
    required this.lowerBack,
    required this.knee,
    required this.sittingHours,
    required this.note,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'dateIso': dateIso,
        'timeOfDay': timeOfDay,
        'neck': neck,
        'upperBack': upperBack,
        'lowerBack': lowerBack,
        'knee': knee,
        'sittingHours': sittingHours,
        'note': note,
      };

  factory PainLog.fromJson(Map<String, dynamic> j) => PainLog(
        id: j['id']?.toString() ?? DateTime.now().microsecondsSinceEpoch.toString(),
        dateIso: j['dateIso']?.toString() ?? todayIso(),
        timeOfDay: j['timeOfDay']?.toString() ?? 'Akşam',
        neck: (j['neck'] as num?)?.toInt() ?? 0,
        upperBack: (j['upperBack'] as num?)?.toInt() ?? 0,
        lowerBack: (j['lowerBack'] as num?)?.toInt() ?? 0,
        knee: (j['knee'] as num?)?.toInt() ?? 0,
        sittingHours: (j['sittingHours'] as num?)?.toDouble() ?? 8.0,
        note: j['note']?.toString() ?? '',
      );
}

class WorkoutLog {
  String id;
  String dateIso;
  int durationMinutes;
  int completedExercises;
  int totalExercises;
  String note;

  WorkoutLog({
    required this.id,
    required this.dateIso,
    required this.durationMinutes,
    required this.completedExercises,
    required this.totalExercises,
    required this.note,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'dateIso': dateIso,
        'durationMinutes': durationMinutes,
        'completedExercises': completedExercises,
        'totalExercises': totalExercises,
        'note': note,
      };

  factory WorkoutLog.fromJson(Map<String, dynamic> j) => WorkoutLog(
        id: j['id']?.toString() ?? DateTime.now().microsecondsSinceEpoch.toString(),
        dateIso: j['dateIso']?.toString() ?? todayIso(),
        durationMinutes: (j['durationMinutes'] as num?)?.toInt() ?? 30,
        completedExercises: (j['completedExercises'] as num?)?.toInt() ?? 0,
        totalExercises: (j['totalExercises'] as num?)?.toInt() ?? 0,
        note: j['note']?.toString() ?? '',
      );
}

class WatchMetric {
  String dateIso;
  int? steps;
  int? restingHr;
  double? sleepHours;
  int? spo2;
  int? stress;

  WatchMetric({
    required this.dateIso,
    this.steps,
    this.restingHr,
    this.sleepHours,
    this.spo2,
    this.stress,
  });

  Map<String, dynamic> toJson() => {
        'dateIso': dateIso,
        'steps': steps,
        'restingHr': restingHr,
        'sleepHours': sleepHours,
        'spo2': spo2,
        'stress': stress,
      };

  factory WatchMetric.fromJson(Map<String, dynamic> j) => WatchMetric(
        dateIso: j['dateIso']?.toString() ?? todayIso(),
        steps: (j['steps'] as num?)?.toInt(),
        restingHr: (j['restingHr'] as num?)?.toInt(),
        sleepHours: (j['sleepHours'] as num?)?.toDouble(),
        spo2: (j['spo2'] as num?)?.toInt(),
        stress: (j['stress'] as num?)?.toInt(),
      );
}

class AppData {
  List<ExerciseItem> exercises;
  List<PainLog> painLogs;
  List<WorkoutLog> workoutLogs;
  List<WatchMetric> watchMetrics;
  Map<String, int> postureBreaks;
  int dailyBreakGoal;

  AppData({
    required this.exercises,
    required this.painLogs,
    required this.workoutLogs,
    required this.watchMetrics,
    required this.postureBreaks,
    this.dailyBreakGoal = 4,
  });

  Map<String, dynamic> toJson() => {
        'version': 1,
        'exercises': exercises.map((e) => e.toJson()).toList(),
        'painLogs': painLogs.map((e) => e.toJson()).toList(),
        'workoutLogs': workoutLogs.map((e) => e.toJson()).toList(),
        'watchMetrics': watchMetrics.map((e) => e.toJson()).toList(),
        'postureBreaks': postureBreaks,
        'dailyBreakGoal': dailyBreakGoal,
      };

  factory AppData.fromJson(Map<String, dynamic> j) {
    final breaksRaw = j['postureBreaks'] as Map<String, dynamic>? ?? {};
    final breaks = breaksRaw.map((k, v) => MapEntry(k, (v as num?)?.toInt() ?? 0));
    final exList = (j['exercises'] as List<dynamic>? ?? [])
        .map((e) => ExerciseItem.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList();
    return AppData(
      exercises: exList.isEmpty ? defaultExercises() : exList,
      painLogs: (j['painLogs'] as List<dynamic>? ?? [])
          .map((e) => PainLog.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
      workoutLogs: (j['workoutLogs'] as List<dynamic>? ?? [])
          .map((e) => WorkoutLog.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
      watchMetrics: (j['watchMetrics'] as List<dynamic>? ?? [])
          .map((e) => WatchMetric.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
      postureBreaks: breaks,
      dailyBreakGoal: (j['dailyBreakGoal'] as num?)?.toInt() ?? 4,
    );
  }
}

String todayIso() {
  final n = DateTime.now();
  return '${n.year.toString().padLeft(4, '0')}-${n.month.toString().padLeft(2, '0')}-${n.day.toString().padLeft(2, '0')}';
}

List<ExerciseItem> defaultExercises() => [
      ExerciseItem(
        id: 'ex_1',
        name: 'Kapı Eşiği Göğüs Açma',
        category: '1. Isınma & Kamburluk Açma',
        sets: 2,
        reps: 1,
        holdSeconds: 40,
        restSeconds: 15,
        notes: 'Dirsekler omuz hizasında kapı çerçevesinde. Göğsü nazikçe öne ver, beli çukurlaştırma.',
      ),
      ExerciseItem(
        id: 'ex_2',
        name: 'Havlu Rulosu Torasik Açma',
        category: '1. Isınma & Kamburluk Açma',
        sets: 2,
        reps: 1,
        holdSeconds: 60,
        restSeconds: 20,
        notes: 'Sırtüstü uzan, kürek kemiklerinin altına rulo havlu koy. Kollarını iki yana açıp rahat nefes al.',
      ),
      ExerciseItem(
        id: 'ex_3',
        name: 'Pelvik Tilt (Bel Rahatlatma)',
        category: '1. Isınma & Kamburluk Açma',
        sets: 2,
        reps: 12,
        holdSeconds: 3,
        restSeconds: 15,
        notes: 'Sırtüstü dizler bükülü. Bel boşluğunu nazikçe yere bastırıp 3 sn tut, gevşet. Oturma yükünü alır.',
      ),
      ExerciseItem(
        id: 'ex_4',
        name: 'Sırtüstü Chin Tuck',
        category: '2. Boyun Düzleşmesi',
        sets: 3,
        reps: 10,
        holdSeconds: 6,
        restSeconds: 25,
        notes: 'Baş yerdeyken gıdı çıkarır gibi çeneyi nazikçe geriye çek. Zorlama ve keskin acı olmamalı.',
      ),
      ExerciseItem(
        id: 'ex_5',
        name: 'İzometrik Boyun Direnci',
        category: '2. Boyun Düzleşmesi',
        sets: 2,
        reps: 3,
        holdSeconds: 10,
        restSeconds: 20,
        notes: 'Elini alın, sağ şakak ve sol şakağa koyup başı oynatmadan %30 güçle hafifçe it (3 yön = 1 set).',
      ),
      ExerciseItem(
        id: 'ex_6',
        name: 'Üst Trapez & Boyun Yanı Esnetme',
        category: '2. Boyun Düzleşmesi',
        sets: 2,
        reps: 2,
        holdSeconds: 25,
        restSeconds: 10,
        notes: 'Başı çekiştirmeden nazikçe sağa ve sola eğ (her iki yan = 1 set). Karşı omzu aşağıda tut.',
      ),
      ExerciseItem(
        id: 'ex_7',
        name: 'Duvar Meleği (Wall Angels)',
        category: '3. Sırt & Kürek Kemiği',
        sets: 3,
        reps: 10,
        holdSeconds: 0,
        restSeconds: 30,
        notes: 'Bel, sırt ve baş duvara yakın; kolları W pozisyonundan Y pozisyonuna yavaşça kaydır.',
      ),
      ExerciseItem(
        id: 'ex_8',
        name: 'Kürek Kemiği Sıkıştırma',
        category: '3. Sırt & Kürek Kemiği',
        sets: 3,
        reps: 12,
        holdSeconds: 5,
        restSeconds: 25,
        notes: 'Omuzları kulaklara kaldırmadan kürek kemiklerini arkada birbirine yaklaştırıp 5 sn tut.',
      ),
      ExerciseItem(
        id: 'ex_9',
        name: 'Dead Bug (Simetrik Core)',
        category: '4. Bel & Omurga Stabilite',
        sets: 3,
        reps: 10,
        holdSeconds: 0,
        restSeconds: 30,
        notes: 'Sırtüstü beli yere sabitle, ters kol ve bacağı yavaşça uzat. Belin yerden kalkmasın.',
      ),
      ExerciseItem(
        id: 'ex_10',
        name: 'Köprü (Glute Bridge)',
        category: '4. Bel & Omurga Stabilite',
        sets: 3,
        reps: 12,
        holdSeconds: 3,
        restSeconds: 25,
        notes: 'Dizlere yük bindirmeden kalçayı kaldır, tepede 3 sn sık. Oturmaktan zayıflayan kalçayı açar.',
      ),
      ExerciseItem(
        id: 'ex_11',
        name: 'Yan Plank (Sağ & Sol Eşit)',
        category: '4. Bel & Omurga Stabilite',
        sets: 2,
        reps: 2,
        holdSeconds: 25,
        restSeconds: 20,
        notes: 'Sağ ve sol taraf eşit süre (diz bükülü versiyon uygundur). Omurgayı iki yandan dengeli destekler.',
      ),
      ExerciseItem(
        id: 'ex_12',
        name: 'Diyafram Nefesi Soğuma',
        category: '5. Soğuma',
        sets: 1,
        reps: 1,
        holdSeconds: 180,
        restSeconds: 0,
        notes: 'Sırtüstü dizler bükülü. 4 sn burundan karına al, 6 sn yavaşça ver. Boyun/omuz gerginliğini indirir.',
      ),
    ];

// ===================== ANA KABUK =====================

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  static const _storageKey = 'omurga_takip_data_v1';
  int _tabIndex = 0;
  bool _loading = true;
  late AppData _data;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw != null && raw.isNotEmpty) {
      try {
        _data = AppData.fromJson(Map<String, dynamic>.from(jsonDecode(raw) as Map));
      } catch (_) {
        _data = _freshData();
      }
    } else {
      _data = _freshData();
    }
    setState(() => _loading = false);
  }

  AppData _freshData() => AppData(
        exercises: defaultExercises(),
        painLogs: [],
        workoutLogs: [],
        watchMetrics: [],
        postureBreaks: {},
      );

  Future<void> _saveData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_storageKey, jsonEncode(_data.toJson()));
    if (mounted) setState(() {});
  }

  void _addPostureBreak() {
    final t = todayIso();
    _data.postureBreaks[t] = (_data.postureBreaks[t] ?? 0) + 1;
    HapticFeedback.mediumImpact();
    _saveData();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Duruş molası kaydedildi! Bugün: ${_data.postureBreaks[t]}/${_data.dailyBreakGoal}'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _openPainDialog({String initialTime = 'Akşam'}) {
    String selectedTime = initialTime;
    int neck = 3;
    int upperBack = 3;
    int lowerBack = 3;
    int knee = 0;
    double sitting = 8.0;
    final noteCtrl = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF1E293B),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModal) => Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 24,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Ağrı & Oturma Kaydı', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  children: ['Sabah', 'Öğlen', 'Akşam'].map((t) {
                    return ChoiceChip(
                      label: Text(t),
                      selected: selectedTime == t,
                      onSelected: (_) => setModal(() => selectedTime = t),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 12),
                _painSlider('Boyun Ağrısı / Gerginlik', neck, (v) => setModal(() => neck = v)),
                _painSlider('Sırt / Kamburluk Ağrısı', upperBack, (v) => setModal(() => upperBack = v)),
                _painSlider('Bel Ağrısı', lowerBack, (v) => setModal(() => lowerBack = v)),
                _painSlider('Diz Hassasiyeti', knee, (v) => setModal(() => knee = v)),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Günlük Oturma Süresi'),
                    Text('${sitting.toStringAsFixed(1)} saat', style: const TextStyle(fontWeight: FontWeight.bold)),
                  ],
                ),
                Slider(
                  value: sitting,
                  min: 0,
                  max: 16,
                  divisions: 32,
                  onChanged: (v) => setModal(() => sitting = v),
                ),
                TextField(
                  controller: noteCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Kısa not (ör. uzun masa başı, egzersiz sonrası rahatladı)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () {
                      _data.painLogs.insert(
                        0,
                        PainLog(
                          id: DateTime.now().microsecondsSinceEpoch.toString(),
                          dateIso: todayIso(),
                          timeOfDay: selectedTime,
                          neck: neck,
                          upperBack: upperBack,
                          lowerBack: lowerBack,
                          knee: knee,
                          sittingHours: sitting,
                          note: noteCtrl.text.trim(),
                        ),
                      );
                      _saveData();
                      Navigator.pop(ctx);
                    },
                    icon: const Icon(Icons.check),
                    label: const Text('Kaydet'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _painSlider(String label, int val, ValueChanged<int> onChanged) {
    final color = val <= 3
        ? const Color(0xFF14B8A6)
        : (val <= 6 ? const Color(0xFFF59E0B) : const Color(0xFFEF4444));
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label),
            Text('$val / 10', style: TextStyle(fontWeight: FontWeight.bold, color: color)),
          ],
        ),
        Slider(
          value: val.toDouble(),
          min: 0,
          max: 10,
          divisions: 10,
          activeColor: color,
          onChanged: (v) => onChanged(v.round()),
        ),
      ],
    );
  }

  Future<void> _startWorkout() async {
    if (_data.exercises.isEmpty) return;
    final result = await Navigator.push<WorkoutLog>(
      context,
      MaterialPageRoute(builder: (_) => WorkoutPlayerPage(exercises: _data.exercises)),
    );
    if (result != null) {
      _data.workoutLogs.insert(0, result);
      await _saveData();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Tebrikler! ${result.durationMinutes} dk seans kaydedildi.')),
        );
        _openPainDialog(initialTime: 'Akşam');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final pages = [
      DashboardTab(
        data: _data,
        onAddBreak: _addPostureBreak,
        onAddPain: () => _openPainDialog(),
        onStartWorkout: _startWorkout,
        onDeletePain: (id) {
          _data.painLogs.removeWhere((e) => e.id == id);
          _saveData();
        },
      ),
      RoutineTab(
        data: _data,
        onChanged: _saveData,
        onStartWorkout: _startWorkout,
      ),
      WatchTab(
        data: _data,
        onChanged: _saveData,
      ),
      ReportTab(
        data: _data,
        onRestore: (restored) {
          _data = restored;
          _saveData();
        },
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F172A),
        title: const Text('Omurga & Sağlık Takip', style: TextStyle(fontWeight: FontWeight.w700)),
        actions: [
          IconButton(
            tooltip: 'Ağrı Kaydı Ekle',
            icon: const Icon(Icons.add_chart),
            onPressed: () => _openPainDialog(),
          ),
        ],
      ),
      body: pages[_tabIndex],
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF1E293B),
        selectedIndex: _tabIndex,
        onDestinationSelected: (i) => setState(() => _tabIndex = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.dashboard_outlined), selectedIcon: Icon(Icons.dashboard), label: 'Özet'),
          NavigationDestination(icon: Icon(Icons.fitness_center_outlined), selectedIcon: Icon(Icons.fitness_center), label: '30 Dk Rutin'),
          NavigationDestination(icon: Icon(Icons.watch_outlined), selectedIcon: Icon(Icons.watch), label: 'Saat'),
          NavigationDestination(icon: Icon(Icons.description_outlined), selectedIcon: Icon(Icons.description), label: 'AI Rapor'),
        ],
      ),
    );
  }
}

// ===================== 1. SEKME: OZET =====================

class DashboardTab extends StatelessWidget {
  final AppData data;
  final VoidCallback onAddBreak;
  final VoidCallback onAddPain;
  final VoidCallback onStartWorkout;
  final ValueChanged<String> onDeletePain;

  const DashboardTab({
    super.key,
    required this.data,
    required this.onAddBreak,
    required this.onAddPain,
    required this.onStartWorkout,
    required this.onDeletePain,
  });

  int _calcStreak() {
    final dates = data.workoutLogs.map((e) => e.dateIso).toSet();
    if (dates.isEmpty) return 0;
    int streak = 0;
    DateTime cursor = DateTime.now();
    for (int i = 0; i < 365; i++) {
      final iso =
          '${cursor.year.toString().padLeft(4, '0')}-${cursor.month.toString().padLeft(2, '0')}-${cursor.day.toString().padLeft(2, '0')}';
      if (dates.contains(iso)) {
        streak++;
      } else if (i > 0) {
        break;
      }
      cursor = cursor.subtract(const Duration(days: 1));
    }
    return streak;
  }

  double _avg(Iterable<num> vals) {
    if (vals.isEmpty) return 0;
    return vals.reduce((a, b) => a + b) / vals.length;
  }

  @override
  Widget build(BuildContext context) {
    final today = todayIso();
    final breaksToday = data.postureBreaks[today] ?? 0;
    final doneToday = data.workoutLogs.any((w) => w.dateIso == today);
    final cutoff = DateTime.now().subtract(const Duration(days: 7));
    final recentPain = data.painLogs.where((p) {
      final dt = DateTime.tryParse(p.dateIso);
      return dt != null && !dt.isBefore(DateTime(cutoff.year, cutoff.month, cutoff.day));
    }).toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: const Color(0xFF1E293B),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFF14B8A6), width: 1),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Bugünkü 30 Dk Rutinin', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  Chip(
                    label: Text(doneToday ? 'Tamamlandı' : '${data.exercises.length} Hareket'),
                    backgroundColor: doneToday ? const Color(0xFF0F766E) : const Color(0xFF334155),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                'Seri: ${_calcStreak()} gün  •  Toplam Seans: ${data.workoutLogs.length}',
                style: const TextStyle(color: Color(0xFF94A3B8)),
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: onStartWorkout,
                  icon: const Icon(Icons.play_arrow),
                  label: Text(doneToday ? 'Rutini Tekrar Başlat' : 'Akşam Egzersizini Başlat'),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF1E293B),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Expanded(
                    child: Text('Gün İçi Kambur-Duruş Molası', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                  ),
                  Text(
                    '$breaksToday / ${data.dailyBreakGoal}',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF2DD4BF)),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              const Text(
                'Ayağa kalk, 20 sn omuzları geriye al + 5 kez nazik Chin Tuck yap ve işaretle.',
                style: TextStyle(fontSize: 13, color: Color(0xFF94A3B8)),
              ),
              const SizedBox(height: 10),
              LinearProgressIndicator(
                value: (breaksToday / data.dailyBreakGoal).clamp(0.0, 1.0),
                minHeight: 8,
                borderRadius: BorderRadius.circular(8),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: onAddBreak,
                      icon: const Icon(Icons.accessibility_new),
                      label: const Text('+1 Duruş Molası'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: onAddPain,
                      icon: const Icon(Icons.edit_note),
                      label: const Text('Ağrı Kaydet'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF1E293B),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Son 7 Gün Ortalama Ağrı (0–10)', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              Row(
                children: [
                  _miniStat('Boyun', recentPain.isEmpty ? '-' : _avg(recentPain.map((e) => e.neck)).toStringAsFixed(1)),
                  _miniStat('Sırt', recentPain.isEmpty ? '-' : _avg(recentPain.map((e) => e.upperBack)).toStringAsFixed(1)),
                  _miniStat('Bel', recentPain.isEmpty ? '-' : _avg(recentPain.map((e) => e.lowerBack)).toStringAsFixed(1)),
                  _miniStat('Oturma', recentPain.isEmpty ? '-' : '${_avg(recentPain.map((e) => e.sittingHours)).toStringAsFixed(1)}s'),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        const Text('Son Ağrı Kayıtları', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        if (data.painLogs.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Text('Henüz ağrı kaydı yok. Akşamları 10 saniyede kaydedebilirsin.', style: TextStyle(color: Color(0xFF94A3B8))),
          )
        else
          ...data.painLogs.take(8).map((p) => Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('${p.dateIso} • ${p.timeOfDay} • ${p.sittingHours.toStringAsFixed(1)}s oturma',
                              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                          const SizedBox(height: 4),
                          Text('Boyun: ${p.neck} | Sırt: ${p.upperBack} | Bel: ${p.lowerBack} | Diz: ${p.knee}',
                              style: const TextStyle(color: Color(0xFF2DD4BF), fontSize: 13)),
                          if (p.note.isNotEmpty)
                            Padding(
                              padding: const EdgeInsets.only(top: 4),
                              child: Text(p.note, style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 12)),
                            ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete_outline, size: 20, color: Color(0xFF94A3B8)),
                      onPressed: () => onDeletePain(p.id),
                    ),
                  ],
                ),
              )),
      ],
    );
  }

  Widget _miniStat(String label, String value) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: const Color(0xFF0F172A),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          children: [
            Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF2DD4BF))),
            const SizedBox(height: 2),
            Text(label, style: const TextStyle(fontSize: 12, color: Color(0xFF94A3B8))),
          ],
        ),
      ),
    );
  }
}

// ===================== 2. SEKME: 30 DK RUTIN & GORSEL KARTLAR =====================

class RoutineTab extends StatelessWidget {
  final AppData data;
  final VoidCallback onChanged;
  final VoidCallback onStartWorkout;

  const RoutineTab({
    super.key,
    required this.data,
    required this.onChanged,
    required this.onStartWorkout,
  });

  void _openEditDialog(BuildContext context, {ExerciseItem? existing, int? index}) {
    final nameCtrl = TextEditingController(text: existing?.name ?? '');
    final catCtrl = TextEditingController(text: existing?.category ?? 'Özel Hareket');
    final setsCtrl = TextEditingController(text: (existing?.sets ?? 3).toString());
    final repsCtrl = TextEditingController(text: (existing?.reps ?? 10).toString());
    final holdCtrl = TextEditingController(text: (existing?.holdSeconds ?? 5).toString());
    final restCtrl = TextEditingController(text: (existing?.restSeconds ?? 20).toString());
    final noteCtrl = TextEditingController(text: existing?.notes ?? '');

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1E293B),
        title: Text(existing == null ? 'Yeni Hareket Ekle' : 'Hareketi Düzenle'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'Hareket Adı')),
              TextField(controller: catCtrl, decoration: const InputDecoration(labelText: 'Bölüm / Kategori')),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: setsCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: 'Set'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: repsCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: 'Tekrar'),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: holdCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: 'Tutuş (sn, 0=serbest)'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: restCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: 'Dinlenme (sn)'),
                    ),
                  ),
                ],
              ),
              TextField(
                controller: noteCtrl,
                maxLines: 3,
                decoration: const InputDecoration(labelText: 'Yapılış İpucu / Not'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('İptal')),
          FilledButton(
            onPressed: () {
              final item = ExerciseItem(
                id: existing?.id ?? DateTime.now().microsecondsSinceEpoch.toString(),
                name: nameCtrl.text.trim().isEmpty ? 'Yeni Hareket' : nameCtrl.text.trim(),
                category: catCtrl.text.trim().isEmpty ? 'Genel' : catCtrl.text.trim(),
                sets: int.tryParse(setsCtrl.text) ?? 3,
                reps: int.tryParse(repsCtrl.text) ?? 10,
                holdSeconds: int.tryParse(holdCtrl.text) ?? 0,
                restSeconds: int.tryParse(restCtrl.text) ?? 20,
                notes: noteCtrl.text.trim(),
              );
              if (index != null) {
                data.exercises[index] = item;
              } else {
                data.exercises.add(item);
              }
              onChanged();
              Navigator.pop(ctx);
            },
            child: const Text('Kaydet'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 6),
          child: Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: onStartWorkout,
                  icon: const Icon(Icons.play_arrow),
                  label: const Text('Canlı Sayaçla Başlat'),
                ),
              ),
              const SizedBox(width: 8),
              IconButton.filledTonal(
                tooltip: 'Yeni Hareket Ekle',
                onPressed: () => _openEditDialog(context),
                icon: const Icon(Icons.add),
              ),
              IconButton(
                tooltip: 'Varsayılan Programa Sıfırla',
                onPressed: () {
                  data.exercises = defaultExercises();
                  onChanged();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Varsayılan 30 dk programa dönüldü.')),
                  );
                },
                icon: const Icon(Icons.restore),
              ),
            ],
          ),
        ),
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 0, 16, 8),
          child: Row(
            children: [
              Icon(Icons.touch_app_outlined, size: 15, color: Color(0xFF94A3B8)),
              SizedBox(width: 6),
              Text(
                'Büyük animasyon ve adım adım anlatım için herhangi bir karta dokun.',
                style: TextStyle(fontSize: 12, color: Color(0xFF94A3B8)),
              ),
            ],
          ),
        ),
        Expanded(
          child: ReorderableListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
            itemCount: data.exercises.length,
            onReorder: (oldIndex, newIndex) {
              if (newIndex > oldIndex) newIndex--;
              final item = data.exercises.removeAt(oldIndex);
              data.exercises.insert(newIndex, item);
              onChanged();
            },
            itemBuilder: (ctx, i) {
              final ex = data.exercises[i];
              return GestureDetector(
                key: ValueKey(ex.id),
                onTap: () => showExerciseGuideSheet(
                  context,
                  id: ex.id,
                  name: ex.name,
                  category: ex.category,
                  spec: ex.specLabel,
                  notes: ex.notes,
                ),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E293B),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: const Color(0xFF334155)),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      ExerciseAnimationCard(
                        exerciseId: ex.id,
                        exerciseName: ex.name,
                        height: 76,
                        compact: true,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(ex.category, style: const TextStyle(fontSize: 11, color: Color(0xFF2DD4BF))),
                            const SizedBox(height: 2),
                            Text(ex.name, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 4),
                            Text(ex.specLabel, style: const TextStyle(fontSize: 12, color: Color(0xFFCBD5E1))),
                            const SizedBox(height: 4),
                            const Text(
                              'Nasıl yapılır? ▸',
                              style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Color(0xFF38BDF8)),
                            ),
                          ],
                        ),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            visualDensity: VisualDensity.compact,
                            icon: const Icon(Icons.edit_outlined, size: 19),
                            onPressed: () => _openEditDialog(context, existing: ex, index: i),
                          ),
                          IconButton(
                            visualDensity: VisualDensity.compact,
                            icon: const Icon(Icons.delete_outline, size: 19, color: Color(0xFFEF4444)),
                            onPressed: () {
                              data.exercises.removeAt(i);
                              onChanged();
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

// ===================== CANLI EGZERSIZ SAYACI (ANIMASYONLU) =====================

class WorkoutPlayerPage extends StatefulWidget {
  final List<ExerciseItem> exercises;
  const WorkoutPlayerPage({super.key, required this.exercises});

  @override
  State<WorkoutPlayerPage> createState() => _WorkoutPlayerPageState();
}

class _WorkoutPlayerPageState extends State<WorkoutPlayerPage> {
  int _exIndex = 0;
  int _currentSet = 1;
  int _currentRep = 1;
  String _phase = 'ready'; // ready, work, repRest, setRest, done
  int _secondsLeft = 0;
  bool _isRunning = false;
  Timer? _timer;
  final DateTime _startedAt = DateTime.now();
  final Set<String> _completedIds = {};

  ExerciseItem get _ex => widget.exercises[_exIndex];

  @override
  void initState() {
    super.initState();
    _loadExercise(0);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _loadExercise(int idx) {
    _timer?.cancel();
    setState(() {
      _exIndex = idx;
      _currentSet = 1;
      _currentRep = 1;
      _isRunning = false;
      if (_ex.holdSeconds > 0) {
        _phase = 'ready';
        _secondsLeft = _ex.holdSeconds;
      } else {
        _phase = 'work';
        _secondsLeft = 0;
      }
    });
  }

  void _startTimer() {
    _timer?.cancel();
    _isRunning = true;
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
  }

  void _togglePlay() {
    if (_phase == 'done') return;
    if (_ex.holdSeconds == 0 && _phase == 'work') {
      _completeCurrentSet();
      return;
    }
    if (_isRunning) {
      _timer?.cancel();
      setState(() => _isRunning = false);
    } else {
      setState(() {
        if (_phase == 'ready') _phase = 'work';
        _startTimer();
      });
    }
  }

  void _tick() {
    if (_secondsLeft > 1) {
      setState(() => _secondsLeft--);
      return;
    }
    HapticFeedback.heavyImpact();
    SystemSound.play(SystemSoundType.click);

    if (_phase == 'work') {
      if (_currentRep < _ex.reps) {
        setState(() {
          _phase = 'repRest';
          _secondsLeft = 3;
        });
      } else {
        _completeCurrentSet();
      }
    } else if (_phase == 'repRest') {
      setState(() {
        _currentRep++;
        _phase = 'work';
        _secondsLeft = _ex.holdSeconds;
      });
    } else if (_phase == 'setRest') {
      setState(() {
        _currentSet++;
        _currentRep = 1;
        _phase = 'work';
        if (_ex.holdSeconds > 0) {
          _secondsLeft = _ex.holdSeconds;
        } else {
          _secondsLeft = 0;
          _timer?.cancel();
          _isRunning = false;
        }
      });
    }
  }

  void _completeCurrentSet() {
    if (_currentSet < _ex.sets) {
      if (_ex.restSeconds > 0) {
        setState(() {
          _phase = 'setRest';
          _secondsLeft = _ex.restSeconds;
          _startTimer();
        });
      } else {
        setState(() {
          _currentSet++;
          _currentRep = 1;
          _phase = 'work';
          _secondsLeft = _ex.holdSeconds;
        });
      }
    } else {
      _completedIds.add(_ex.id);
      if (_exIndex < widget.exercises.length - 1) {
        _loadExercise(_exIndex + 1);
      } else {
        _timer?.cancel();
        setState(() {
          _isRunning = false;
          _phase = 'done';
        });
      }
    }
  }

  void _finishSession() {
    _timer?.cancel();
    final mins = DateTime.now().difference(_startedAt).inMinutes;
    Navigator.pop(
      context,
      WorkoutLog(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        dateIso: todayIso(),
        durationMinutes: mins < 1 ? 1 : mins,
        completedExercises: _completedIds.length,
        totalExercises: widget.exercises.length,
        note: '',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final phaseLabel = switch (_phase) {
      'ready' => 'HAZIRLAN',
      'work' => _ex.holdSeconds > 0 ? 'TUT / ÇALIŞ' : 'TEKRARLARI YAP',
      'repRest' => 'GEVŞE (SONRAKİ TEKRAR)',
      'setRest' => 'SET DİNLENMESİ',
      'done' => 'SEANS TAMAMLANDI!',
      _ => '',
    };

    final phaseColor = switch (_phase) {
      'work' => const Color(0xFF14B8A6),
      'setRest' || 'repRest' => const Color(0xFFF59E0B),
      'done' => const Color(0xFF22C55E),
      _ => const Color(0xFF38BDF8),
    };

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F172A),
        title: Text('Hareket ${_exIndex + 1} / ${widget.exercises.length}'),
        actions: [
          IconButton(
            tooltip: 'Adım Adım Rehber',
            icon: const Icon(Icons.help_outline),
            onPressed: () => showExerciseGuideSheet(
              context,
              id: _ex.id,
              name: _ex.name,
              category: _ex.category,
              spec: _ex.specLabel,
              notes: _ex.notes,
            ),
          ),
          TextButton(
            onPressed: _finishSession,
            child: const Text('Bitir'),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        child: Column(
          children: [
            LinearProgressIndicator(
              value: (_exIndex + (_phase == 'done' ? 1 : 0)) / widget.exercises.length,
              minHeight: 7,
              borderRadius: BorderRadius.circular(8),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Text(_ex.category, style: const TextStyle(color: Color(0xFF2DD4BF), fontSize: 12)),
                    const SizedBox(height: 4),
                    Text(
                      _ex.name,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Set $_currentSet / ${_ex.sets}   •   Tekrar $_currentRep / ${_ex.reps}',
                      style: const TextStyle(fontSize: 14, color: Color(0xFFCBD5E1)),
                    ),
                    const SizedBox(height: 12),
                    ExerciseAnimationCard(
                      exerciseId: _ex.id,
                      exerciseName: _ex.name,
                      height: 185,
                    ),
                    const SizedBox(height: 14),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1E293B),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: phaseColor, width: 2.5),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                phaseLabel,
                                style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: phaseColor),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                _ex.holdSeconds > 0 ? 'Her tekrar ${_ex.holdSeconds} sn tutuş' : 'Kendi hızında ${_ex.reps} tekrar',
                                style: const TextStyle(fontSize: 12, color: Color(0xFF94A3B8)),
                              ),
                            ],
                          ),
                          Text(
                            _phase == 'done'
                                ? '✓'
                                : (_ex.holdSeconds == 0 && _phase == 'work' ? '${_ex.reps}x' : '${_secondsLeft}s'),
                            style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: phaseColor),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1E293B),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        _ex.notes.isEmpty ? 'Ağrısız ve kontrollü aralıkta uygula.' : _ex.notes,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 13, color: Color(0xFFCBD5E1)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            if (_phase == 'done')
              SizedBox(
                width: double.infinity,
                height: 50,
                child: FilledButton.icon(
                  onPressed: _finishSession,
                  icon: const Icon(Icons.check_circle),
                  label: const Text('Seansı Kaydet ve Ağrı Puanla'),
                ),
              )
            else ...[
              SizedBox(
                width: double.infinity,
                height: 50,
                child: FilledButton.icon(
                  onPressed: _togglePlay,
                  icon: Icon(
                    _ex.holdSeconds == 0 && _phase == 'work'
                        ? Icons.check
                        : (_isRunning ? Icons.pause : Icons.play_arrow),
                  ),
                  label: Text(
                    _ex.holdSeconds == 0 && _phase == 'work'
                        ? 'Seti Tamamladım'
                        : (_isRunning ? 'Duraklat' : 'Başlat'),
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  OutlinedButton.icon(
                    onPressed: _exIndex > 0 ? () => _loadExercise(_exIndex - 1) : null,
                    icon: const Icon(Icons.skip_previous),
                    label: const Text('Önceki'),
                  ),
                  TextButton(
                    onPressed: _completeCurrentSet,
                    child: const Text('Seti Geç'),
                  ),
                  OutlinedButton.icon(
                    onPressed: _exIndex < widget.exercises.length - 1
                        ? () {
                            _completedIds.add(_ex.id);
                            _loadExercise(_exIndex + 1);
                          }
                        : null,
                    icon: const Icon(Icons.skip_next),
                    label: const Text('Sonraki'),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ===================== 3. SEKME: SAAT & SAGLIK (v1.1 HAZIR) =====================

class WatchTab extends StatelessWidget {
  final AppData data;
  final VoidCallback onChanged;

  const WatchTab({super.key, required this.data, required this.onChanged});

  void _openAddMetricDialog(BuildContext context) {
    final stepsCtrl = TextEditingController();
    final hrCtrl = TextEditingController();
    final sleepCtrl = TextEditingController();
    final spo2Ctrl = TextEditingController();
    final stressCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1E293B),
        title: const Text('Günlük Saat Verisi Ekle'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: stepsCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Adım Sayısı (ör. 6500)')),
              TextField(controller: hrCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Dinlenme Nabzı (bpm)')),
              TextField(controller: sleepCtrl, keyboardType: const TextInputType.numberWithOptions(decimal: true), decoration: const InputDecoration(labelText: 'Uyku Süresi (saat, ör. 7.5)')),
              TextField(controller: spo2Ctrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'SpO2 (%)')),
              TextField(controller: stressCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Stres Skoru (0-100)')),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('İptal')),
          FilledButton(
            onPressed: () {
              final today = todayIso();
              data.watchMetrics.removeWhere((m) => m.dateIso == today);
              data.watchMetrics.insert(
                0,
                WatchMetric(
                  dateIso: today,
                  steps: int.tryParse(stepsCtrl.text),
                  restingHr: int.tryParse(hrCtrl.text),
                  sleepHours: double.tryParse(sleepCtrl.text.replaceAll(',', '.')),
                  spo2: int.tryParse(spo2Ctrl.text),
                  stress: int.tryParse(stressCtrl.text),
                ),
              );
              onChanged();
              Navigator.pop(ctx);
            },
            child: const Text('Kaydet'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF1E293B),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFF59E0B)),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.watch, color: Color(0xFFF59E0B)),
                  SizedBox(width: 8),
                  Text('Xiaomi Smart Band 11 — v1.1 Hazır', style: TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
              SizedBox(height: 8),
              Text(
                'Saat eline ulaştığında v1.1 güncellemesiyle Mi Fitness → Android Health Connect bağlantısını tek dokunuşla açacağız. Şimdilik istersen manuel veri girerek AI rapor çıktısını test edebilirsin.',
                style: TextStyle(fontSize: 13, color: Color(0xFFCBD5E1)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        FilledButton.icon(
          onPressed: () => _openAddMetricDialog(context),
          icon: const Icon(Icons.add),
          label: const Text('Bugün İçin Manuel Saat Verisi Gir'),
        ),
        const SizedBox(height: 16),
        const Text('Kayıtlı Günlük Metrikler', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        if (data.watchMetrics.isEmpty)
          const Text('Henüz saat verisi eklenmedi.', style: TextStyle(color: Color(0xFF94A3B8)))
        else
          ...data.watchMetrics.map((m) => Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(m.dateIso, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF2DD4BF))),
                    const SizedBox(height: 4),
                    Text(
                      'Adım: ${m.steps ?? "-"}  •  Nabız: ${m.restingHr ?? "-"} bpm  •  Uyku: ${m.sleepHours ?? "-"} sa  •  SpO2: ${m.spo2 ?? "-"}%  •  Stres: ${m.stress ?? "-"}',
                      style: const TextStyle(fontSize: 13),
                    ),
                  ],
                ),
              )),
      ],
    );
  }
}

// ===================== 4. SEKME: AI RAPOR (.md) & YEDEK (.json) =====================

class ReportTab extends StatefulWidget {
  final AppData data;
  final ValueChanged<AppData> onRestore;

  const ReportTab({super.key, required this.data, required this.onRestore});

  @override
  State<ReportTab> createState() => _ReportTabState();
}

class _ReportTabState extends State<ReportTab> {
  int _days = 7;

  bool _inRange(String iso) {
    if (_days == 0) return true;
    final dt = DateTime.tryParse(iso);
    if (dt == null) return false;
    final cut = DateTime.now().subtract(Duration(days: _days));
    return !dt.isBefore(DateTime(cut.year, cut.month, cut.day));
  }

  String _avgStr(Iterable<num> nums) {
    if (nums.isEmpty) return '-';
    return (nums.reduce((a, b) => a + b) / nums.length).toStringAsFixed(1);
  }

  String _buildMarkdown() {
    final pains = widget.data.painLogs.where((e) => _inRange(e.dateIso)).toList();
    final workouts = widget.data.workoutLogs.where((e) => _inRange(e.dateIso)).toList();
    final watches = widget.data.watchMetrics.where((e) => _inRange(e.dateIso)).toList();
    final breaks = widget.data.postureBreaks.entries.where((e) => _inRange(e.key)).toList();
    final totalBreaks = breaks.fold<int>(0, (sum, e) => sum + e.value);

    final sb = StringBuffer();
    sb.writeln('# Kişisel Omurga & Sağlık Raporu');
    sb.writeln('- **Oluşturma Tarihi:** ${todayIso()}');
    sb.writeln('- **Dönem:** ${_days == 0 ? "Tüm Zamanlar" : "Son $_days Gün"}');
    sb.writeln('- **Tamamlanan 30 Dk Seans:** ${workouts.length}');
    sb.writeln('- **Toplam Gün İçi Duruş Molası:** $totalBreaks');
    sb.writeln();

    sb.writeln('## Ağrı & Oturma Özeti');
    if (pains.isEmpty) {
      sb.writeln('_Bu dönemde ağrı kaydı yok._');
    } else {
      sb.writeln('- **Ort. Boyun:** ${_avgStr(pains.map((e) => e.neck))} / 10');
      sb.writeln('- **Ort. Sırt:** ${_avgStr(pains.map((e) => e.upperBack))} / 10');
      sb.writeln('- **Ort. Bel:** ${_avgStr(pains.map((e) => e.lowerBack))} / 10');
      sb.writeln('- **Ort. Diz:** ${_avgStr(pains.map((e) => e.knee))} / 10');
      sb.writeln('- **Ort. Oturma:** ${_avgStr(pains.map((e) => e.sittingHours))} saat/gün');
      sb.writeln();
      sb.writeln('| Tarih | Zaman | Boyun | Sırt | Bel | Diz | Oturma(s) | Not |');
      sb.writeln('| :--- | :--- | :---: | :---: | :---: | :---: | :---: | :--- |');
      for (final p in pains) {
        sb.writeln('| ${p.dateIso} | ${p.timeOfDay} | ${p.neck} | ${p.upperBack} | ${p.lowerBack} | ${p.knee} | ${p.sittingHours.toStringAsFixed(1)} | ${p.note} |');
      }
    }

    sb.writeln();
    sb.writeln('## Egzersiz Geçmişi');
    if (workouts.isEmpty) {
      sb.writeln('_Bu dönemde egzersiz kaydı yok._');
    } else {
      for (final w in workouts) {
        sb.writeln('- **${w.dateIso}:** ${w.durationMinutes} dk (${w.completedExercises}/${w.totalExercises} hareket)');
      }
    }

    sb.writeln();
    sb.writeln('## Akıllı Saat Verileri (Xiaomi Smart Band 11)');
    if (watches.isEmpty) {
      sb.writeln('_Henüz saat verisi girilmedi._');
    } else {
      sb.writeln('| Tarih | Adım | Nabız | Uyku(s) | SpO2 | Stres |');
      sb.writeln('| :--- | :---: | :---: | :---: | :---: | :---: |');
      for (final m in watches) {
        sb.writeln('| ${m.dateIso} | ${m.steps ?? "-"} | ${m.restingHr ?? "-"} | ${m.sleepHours ?? "-"} | ${m.spo2 ?? "-"} | ${m.stress ?? "-"} |');
      }
    }

    sb.writeln();
    sb.writeln('## Aktif Egzersiz Programım');
    for (final ex in widget.data.exercises) {
      sb.writeln('- **${ex.name}** (${ex.category}): ${ex.sets}x${ex.reps}${ex.holdSeconds > 0 ? " (${ex.holdSeconds}sn tut)" : ""}');
    }
    return sb.toString();
  }

  Future<void> _shareFile(String filename, String content) async {
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/$filename');
    await file.writeAsString(content);
    await Share.shareXFiles([XFile(file.path)], text: 'Kişisel Sağlık Raporu');
  }

  void _openRestoreDialog() {
    final ctrl = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1E293B),
        title: const Text('JSON Yedeğini Geri Yükle'),
        content: TextField(
          controller: ctrl,
          maxLines: 8,
          decoration: const InputDecoration(
            hintText: 'Daha önce kopyaladığın JSON yedeğini buraya yapıştır...',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('İptal')),
          FilledButton(
            onPressed: () {
              try {
                final parsed = AppData.fromJson(Map<String, dynamic>.from(jsonDecode(ctrl.text) as Map));
                widget.onRestore(parsed);
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Yedek başarıyla geri yüklendi!')),
                );
              } catch (_) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Geçersiz JSON formatı.')),
                );
              }
            },
            child: const Text('Yükle'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final md = _buildMarkdown();
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Rapor Dönemi Seç', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: [7, 14, 30, 0].map((d) {
            return ChoiceChip(
              label: Text(d == 0 ? 'Tümü' : 'Son $d Gün'),
              selected: _days == d,
              onSelected: (_) => setState(() => _days = d),
            );
          }).toList(),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: FilledButton.icon(
                onPressed: () => _shareFile('omurga_ai_rapor_${todayIso()}.md', md),
                icon: const Icon(Icons.share),
                label: const Text('.md Paylaş'),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: md));
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('AI raporu panoya kopyalandı!')),
                  );
                },
                icon: const Icon(Icons.copy),
                label: const Text('Kopyala'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFF1E293B),
            borderRadius: BorderRadius.circular(12),
          ),
          child: SelectableText(
            md,
            style: const TextStyle(fontFamily: 'monospace', fontSize: 12, color: Color(0xFFCBD5E1)),
          ),
        ),
        const SizedBox(height: 20),
        const Text('Veri Yedeği (Güncellemeler İçin)', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () {
                  final j = const JsonEncoder.withIndent('  ').convert(widget.data.toJson());
                  _shareFile('omurga_yedek_${todayIso()}.json', j);
                },
                icon: const Icon(Icons.backup),
                label: const Text('JSON Yedekle'),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: _openRestoreDialog,
                icon: const Icon(Icons.restore_page),
                label: const Text('Geri Yükle'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
reps: 12,
        holdSeconds: 5,
        restSeconds: 25,
        notes: 'Omuzları kulaklara kaldırmadan kürek kemiklerini arkada birbirine yaklaştırıp 5 sn tut.',
      ),
      ExerciseItem(
        id: 'ex_9',
        name: 'Dead Bug (Simetrik Core)',
        category: '4. Bel & Omurga Stabilite',
        sets: 3,
        reps: 10,
        holdSeconds: 0,
        restSeconds: 30,
        notes: 'Sırtüstü beli yere sabitle, ters kol ve bacağı yavaşça uzat. Belin yerden kalkmasın.',
      ),
      ExerciseItem(
        id: 'ex_10',
        name: 'Köprü (Glute Bridge)',
        category: '4. Bel & Omurga Stabilite',
        sets: 3,
        reps: 12,
        holdSeconds: 3,
        restSeconds: 25,
        notes: 'Dizlere yük bindirmeden kalçayı kaldır, tepede 3 sn sık. Oturmaktan zayıflayan kalçayı açar.',
      ),
      ExerciseItem(
        id: 'ex_11',
        name: 'Yan Plank (Sağ & Sol Eşit)',
        category: '4. Bel & Omurga Stabilite',
        sets: 2,
        reps: 2,
        holdSeconds: 25,
        restSeconds: 20,
        notes: 'Sağ ve sol taraf eşit süre (diz bükülü versiyon uygundur). Omurgayı iki yandan dengeli destekler.',
      ),
      ExerciseItem(
        id: 'ex_12',
        name: 'Diyafram Nefesi Soğuma',
        category: '5. Soğuma',
        sets: 1,
        reps: 1,
        holdSeconds: 180,
        restSeconds: 0,
        notes: 'Sırtüstü dizler bükülü. 4 sn burundan karına al, 6 sn yavaşça ver. Boyun/omuz gerginliğini indirir.',
      ),
    ];

// ===================== ANA KABUK =====================

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  static const _storageKey = 'omurga_takip_data_v1';
  int _tabIndex = 0;
  bool _loading = true;
  late AppData _data;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw != null && raw.isNotEmpty) {
      try {
        _data = AppData.fromJson(Map<String, dynamic>.from(jsonDecode(raw) as Map));
      } catch (_) {
        _data = _freshData();
      }
    } else {
      _data = _freshData();
    }
    setState(() => _loading = false);
  }

  AppData _freshData() => AppData(
        exercises: defaultExercises(),
        painLogs: [],
        workoutLogs: [],
        watchMetrics: [],
        postureBreaks: {},
      );

  Future<void> _saveData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_storageKey, jsonEncode(_data.toJson()));
    if (mounted) setState(() {});
  }

  void _addPostureBreak() {
    final t = todayIso();
    _data.postureBreaks[t] = (_data.postureBreaks[t] ?? 0) + 1;
    HapticFeedback.mediumImpact();
    _saveData();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Duruş molası kaydedildi! Bugün: ${_data.postureBreaks[t]}/${_data.dailyBreakGoal}'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _openPainDialog({String initialTime = 'Akşam'}) {
    String selectedTime = initialTime;
    int neck = 3;
    int upperBack = 3;
    int lowerBack = 3;
    int knee = 0;
    double sitting = 8.0;
    final noteCtrl = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF1E293B),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModal) => Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 24,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Ağrı & Oturma Kaydı', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  children: ['Sabah', 'Öğlen', 'Akşam'].map((t) {
                    return ChoiceChip(
                      label: Text(t),
                      selected: selectedTime == t,
                      onSelected: (_) => setModal(() => selectedTime = t),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 12),
                _painSlider('Boyun Ağrısı / Gerginlik', neck, (v) => setModal(() => neck = v)),
                _painSlider('Sırt / Kamburluk Ağrısı', upperBack, (v) => setModal(() => upperBack = v)),
                _painSlider('Bel Ağrısı', lowerBack, (v) => setModal(() => lowerBack = v)),
                _painSlider('Diz Hassasiyeti', knee, (v) => setModal(() => knee = v)),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Günlük Oturma Süresi'),
                    Text('${sitting.toStringAsFixed(1)} saat', style: const TextStyle(fontWeight: FontWeight.bold)),
                  ],
                ),
                Slider(
                  value: sitting,
                  min: 0,
                  max: 16,
                  divisions: 32,
                  onChanged: (v) => setModal(() => sitting = v),
                ),
                TextField(
                  controller: noteCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Kısa not (ör. uzun masa başı, egzersiz sonrası rahatladı)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () {
                      _data.painLogs.insert(
                        0,
                        PainLog(
                          id: DateTime.now().microsecondsSinceEpoch.toString(),
                          dateIso: todayIso(),
                          timeOfDay: selectedTime,
                          neck: neck,
                          upperBack: upperBack,
                          lowerBack: lowerBack,
                          knee: knee,
                          sittingHours: sitting,
                          note: noteCtrl.text.trim(),
                        ),
                      );
                      _saveData();
                      Navigator.pop(ctx);
                    },
                    icon: const Icon(Icons.check),
                    label: const Text('Kaydet'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _painSlider(String label, int val, ValueChanged<int> onChanged) {
    final color = val <= 3
        ? const Color(0xFF14B8A6)
        : (val <= 6 ? const Color(0xFFF59E0B) : const Color(0xFFEF4444));
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label),
            Text('$val / 10', style: TextStyle(fontWeight: FontWeight.bold, color: color)),
          ],
        ),
        Slider(
          value: val.toDouble(),
          min: 0,
          max: 10,
          divisions: 10,
          activeColor: color,
          onChanged: (v) => onChanged(v.round()),
        ),
      ],
    );
  }

  Future<void> _startWorkout() async {
    if (_data.exercises.isEmpty) return;
    final result = await Navigator.push<WorkoutLog>(
      context,
      MaterialPageRoute(builder: (_) => WorkoutPlayerPage(exercises: _data.exercises)),
    );
    if (result != null) {
      _data.workoutLogs.insert(0, result);
      await _saveData();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Tebrikler! ${result.durationMinutes} dk seans kaydedildi.')),
        );
        _openPainDialog(initialTime: 'Akşam');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final pages = [
      DashboardTab(
        data: _data,
        onAddBreak: _addPostureBreak,
        onAddPain: () => _openPainDialog(),
        onStartWorkout: _startWorkout,
        onDeletePain: (id) {
          _data.painLogs.removeWhere((e) => e.id == id);
          _saveData();
        },
      ),
      RoutineTab(
        data: _data,
        onChanged: _saveData,
        onStartWorkout: _startWorkout,
      ),
      WatchTab(
        data: _data,
        onChanged: _saveData,
      ),
      ReportTab(
        data: _data,
        onRestore: (restored) {
          _data = restored;
          _saveData();
        },
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F172A),
        title: const Text('Omurga & Sağlık Takip', style: TextStyle(fontWeight: FontWeight.w700)),
        actions: [
          IconButton(
            tooltip: 'Ağrı Kaydı Ekle',
            icon: const Icon(Icons.add_chart),
            onPressed: () => _openPainDialog(),
          ),
        ],
      ),
      body: pages[_tabIndex],
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF1E293B),
        selectedIndex: _tabIndex,
        onDestinationSelected: (i) => setState(() => _tabIndex = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.dashboard_outlined), selectedIcon: Icon(Icons.dashboard), label: 'Özet'),
          NavigationDestination(icon: Icon(Icons.fitness_center_outlined), selectedIcon: Icon(Icons.fitness_center), label: '30 Dk Rutin'),
          NavigationDestination(icon: Icon(Icons.watch_outlined), selectedIcon: Icon(Icons.watch), label: 'Saat'),
          NavigationDestination(icon: Icon(Icons.description_outlined), selectedIcon: Icon(Icons.description), label: 'AI Rapor'),
        ],
      ),
    );
  }
}

// ===================== 1. SEKME: OZET =====================

class DashboardTab extends StatelessWidget {
  final AppData data;
  final VoidCallback onAddBreak;
  final VoidCallback onAddPain;
  final VoidCallback onStartWorkout;
  final ValueChanged<String> onDeletePain;

  const DashboardTab({
    super.key,
    required this.data,
    required this.onAddBreak,
    required this.onAddPain,
    required this.onStartWorkout,
    required this.onDeletePain,
  });

  int _calcStreak() {
    final dates = data.workoutLogs.map((e) => e.dateIso).toSet();
    if (dates.isEmpty) return 0;
    int streak = 0;
    DateTime cursor = DateTime.now();
    for (int i = 0; i < 365; i++) {
      final iso =
          '${cursor.year.toString().padLeft(4, '0')}-${cursor.month.toString().padLeft(2, '0')}-${cursor.day.toString().padLeft(2, '0')}';
      if (dates.contains(iso)) {
        streak++;
      } else if (i > 0) {
        break;
      }
      cursor = cursor.subtract(const Duration(days: 1));
    }
    return streak;
  }

  double _avg(Iterable<num> vals) {
    if (vals.isEmpty) return 0;
    return vals.reduce((a, b) => a + b) / vals.length;
  }

  @override
  Widget build(BuildContext context) {
    final today = todayIso();
    final breaksToday = data.postureBreaks[today] ?? 0;
    final doneToday = data.workoutLogs.any((w) => w.dateIso == today);
    final cutoff = DateTime.now().subtract(const Duration(days: 7));
    final recentPain = data.painLogs.where((p) {
      final dt = DateTime.tryParse(p.dateIso);
      return dt != null && !dt.isBefore(DateTime(cutoff.year, cutoff.month, cutoff.day));
    }).toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: const Color(0xFF1E293B),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFF14B8A6), width: 1),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Bugünkü 30 Dk Rutinin', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  Chip(
                    label: Text(doneToday ? 'Tamamlandı' : '${data.exercises.length} Hareket'),
                    backgroundColor: doneToday ? const Color(0xFF0F766E) : const Color(0xFF334155),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                'Seri: ${_calcStreak()} gün  •  Toplam Seans: ${data.workoutLogs.length}',
                style: const TextStyle(color: Color(0xFF94A3B8)),
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: onStartWorkout,
                  icon: const Icon(Icons.play_arrow),
                  label: Text(doneToday ? 'Rutini Tekrar Başlat' : 'Akşam Egzersizini Başlat'),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF1E293B),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Expanded(
                    child: Text('Gün İçi Kambur-Duruş Molası', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                  ),
                  Text(
                    '$breaksToday / ${data.dailyBreakGoal}',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF2DD4BF)),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              const Text(
                'Ayağa kalk, 20 sn omuzları geriye al + 5 kez nazik Chin Tuck yap ve işaretle.',
                style: TextStyle(fontSize: 13, color: Color(0xFF94A3B8)),
              ),
              const SizedBox(height: 10),
              LinearProgressIndicator(
                value: (breaksToday / data.dailyBreakGoal).clamp(0.0, 1.0),
                minHeight: 8,
                borderRadius: BorderRadius.circular(8),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: onAddBreak,
                      icon: const Icon(Icons.accessibility_new),
                      label: const Text('+1 Duruş Molası'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: onAddPain,
                      icon: const Icon(Icons.edit_note),
                      label: const Text('Ağrı Kaydet'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF1E293B),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Son 7 Gün Ortalama Ağrı (0–10)', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              Row(
                children: [
                  _miniStat('Boyun', recentPain.isEmpty ? '-' : _avg(recentPain.map((e) => e.neck)).toStringAsFixed(1)),
                  _miniStat('Sırt', recentPain.isEmpty ? '-' : _avg(recentPain.map((e) => e.upperBack)).toStringAsFixed(1)),
                  _miniStat('Bel', recentPain.isEmpty ? '-' : _avg(recentPain.map((e) => e.lowerBack)).toStringAsFixed(1)),
                  _miniStat('Oturma', recentPain.isEmpty ? '-' : '${_avg(recentPain.map((e) => e.sittingHours)).toStringAsFixed(1)}s'),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        const Text('Son Ağrı Kayıtları', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        if (data.painLogs.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Text('Henüz ağrı kaydı yok. Akşamları 10 saniyede kaydedebilirsin.', style: TextStyle(color: Color(0xFF94A3B8))),
          )
        else
          ...data.painLogs.take(8).map((p) => Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('${p.dateIso} • ${p.timeOfDay} • ${p.sittingHours.toStringAsFixed(1)}s oturma',
                              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                          const SizedBox(height: 4),
                          Text('Boyun: ${p.neck} | Sırt: ${p.upperBack} | Bel: ${p.lowerBack} | Diz: ${p.knee}',
                              style: const TextStyle(color: Color(0xFF2DD4BF), fontSize: 13)),
                          if (p.note.isNotEmpty)
                            Padding(
                              padding: const EdgeInsets.only(top: 4),
                              child: Text(p.note, style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 12)),
                            ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete_outline, size: 20, color: Color(0xFF94A3B8)),
                      onPressed: () => onDeletePain(p.id),
                    ),
                  ],
                ),
              )),
      ],
    );
  }

  Widget _miniStat(String label, String value) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: const Color(0xFF0F172A),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          children: [
            Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF2DD4BF))),
            const SizedBox(height: 2),
            Text(label, style: const TextStyle(fontSize: 12, color: Color(0xFF94A3B8))),
          ],
        ),
      ),
    );
  }
}

// ===================== 2. SEKME: 30 DK RUTIN & OZELLESTIRME =====================

class RoutineTab extends StatelessWidget {
  final AppData data;
  final VoidCallback onChanged;
  final VoidCallback onStartWorkout;

  const RoutineTab({
    super.key,
    required this.data,
    required this.onChanged,
    required this.onStartWorkout,
  });

  void _openEditDialog(BuildContext context, {ExerciseItem? existing, int? index}) {
    final nameCtrl = TextEditingController(text: existing?.name ?? '');
    final catCtrl = TextEditingController(text: existing?.category ?? 'Özel Hareket');
    final setsCtrl = TextEditingController(text: (existing?.sets ?? 3).toString());
    final repsCtrl = TextEditingController(text: (existing?.reps ?? 10).toString());
    final holdCtrl = TextEditingController(text: (existing?.holdSeconds ?? 5).toString());
    final restCtrl = TextEditingController(text: (existing?.restSeconds ?? 20).toString());
    final noteCtrl = TextEditingController(text: existing?.notes ?? '');

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1E293B),
        title: Text(existing == null ? 'Yeni Hareket Ekle' : 'Hareketi Düzenle'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'Hareket Adı')),
              TextField(controller: catCtrl, decoration: const InputDecoration(labelText: 'Bölüm / Kategori')),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: setsCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: 'Set'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: repsCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: 'Tekrar'),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: holdCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: 'Tutuş (sn, 0=serbest)'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: restCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: 'Dinlenme (sn)'),
                    ),
                  ),
                ],
              ),
              TextField(
                controller: noteCtrl,
                maxLines: 3,
                decoration: const InputDecoration(labelText: 'Yapılış İpucu / Not'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('İptal')),
          FilledButton(
            onPressed: () {
              final item = ExerciseItem(
                id: existing?.id ?? DateTime.now().microsecondsSinceEpoch.toString(),
                name: nameCtrl.text.trim().isEmpty ? 'Yeni Hareket' : nameCtrl.text.trim(),
                category: catCtrl.text.trim().isEmpty ? 'Genel' : catCtrl.text.trim(),
                sets: int.tryParse(setsCtrl.text) ?? 3,
                reps: int.tryParse(repsCtrl.text) ?? 10,
                holdSeconds: int.tryParse(holdCtrl.text) ?? 0,
                restSeconds: int.tryParse(restCtrl.text) ?? 20,
                notes: noteCtrl.text.trim(),
              );
              if (index != null) {
                data.exercises[index] = item;
              } else {
                data.exercises.add(item);
              }
              onChanged();
              Navigator.pop(ctx);
            },
            child: const Text('Kaydet'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: onStartWorkout,
                  icon: const Icon(Icons.play_arrow),
                  label: const Text('Canlı Sayaçla Başlat'),
                ),
              ),
              const SizedBox(width: 8),
              IconButton.filledTonal(
                tooltip: 'Yeni Hareket Ekle',
                onPressed: () => _openEditDialog(context),
                icon: const Icon(Icons.add),
              ),
              IconButton(
                tooltip: 'Varsayılan Programa Sıfırla',
                onPressed: () {
                  data.exercises = defaultExercises();
                  onChanged();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Varsayılan 30 dk programa dönüldü.')),
                  );
                },
                icon: const Icon(Icons.restore),
              ),
            ],
          ),
        ),
        Expanded(
          child: ReorderableListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
            itemCount: data.exercises.length,
            onReorder: (oldIndex, newIndex) {
              if (newIndex > oldIndex) newIndex--;
              final item = data.exercises.removeAt(oldIndex);
              data.exercises.insert(newIndex, item);
              onChanged();
            },
            itemBuilder: (ctx, i) {
              final ex = data.exercises[i];
              final spec = ex.holdSeconds > 0
                  ? '${ex.sets} set × ${ex.reps} tek. • ${ex.holdSeconds} sn tut • ${ex.restSeconds} sn dinlen'
                  : '${ex.sets} set × ${ex.reps} tekrar • ${ex.restSeconds} sn dinlen';
              return Container(
                key: ValueKey(ex.id),
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(top: 4, right: 8),
                      child: Icon(Icons.drag_handle, color: Color(0xFF64748B)),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(ex.category, style: const TextStyle(fontSize: 11, color: Color(0xFF2DD4BF))),
                          const SizedBox(height: 2),
                          Text(ex.name, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 4),
                          Text(spec, style: const TextStyle(fontSize: 12, color: Color(0xFFCBD5E1))),
                          if (ex.notes.isNotEmpty)
                            Padding(
                              padding: const EdgeInsets.only(top: 4),
                              child: Text(ex.notes, style: const TextStyle(fontSize: 12, color: Color(0xFF94A3B8))),
                            ),
                        ],
                      ),
                    ),
                    Column(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit_outlined, size: 20),
                          onPressed: () => _openEditDialog(context, existing: ex, index: i),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete_outline, size: 20, color: Color(0xFFEF4444)),
                          onPressed: () {
                            data.exercises.removeAt(i);
                            onChanged();
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

// ===================== CANLI EGZERSIZ SAYACI =====================

class WorkoutPlayerPage extends StatefulWidget {
  final List<ExerciseItem> exercises;
  const WorkoutPlayerPage({super.key, required this.exercises});

  @override
  State<WorkoutPlayerPage> createState() => _WorkoutPlayerPageState();
}

class _WorkoutPlayerPageState extends State<WorkoutPlayerPage> {
  int _exIndex = 0;
  int _currentSet = 1;
  int _currentRep = 1;
  String _phase = 'ready'; // ready, work, repRest, setRest, done
  int _secondsLeft = 0;
  bool _isRunning = false;
  Timer? _timer;
  final DateTime _startedAt = DateTime.now();
  final Set<String> _completedIds = {};

  ExerciseItem get _ex => widget.exercises[_exIndex];

  @override
  void initState() {
    super.initState();
    _loadExercise(0);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _loadExercise(int idx) {
    _timer?.cancel();
    setState(() {
      _exIndex = idx;
      _currentSet = 1;
      _currentRep = 1;
      _isRunning = false;
      if (_ex.holdSeconds > 0) {
        _phase = 'ready';
        _secondsLeft = _ex.holdSeconds;
      } else {
        _phase = 'work';
        _secondsLeft = 0;
      }
    });
  }

  void _startTimer() {
    _timer?.cancel();
    _isRunning = true;
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
  }

  void _togglePlay() {
    if (_phase == 'done') return;
    if (_ex.holdSeconds == 0 && _phase == 'work') {
      _completeCurrentSet();
      return;
    }
    if (_isRunning) {
      _timer?.cancel();
      setState(() => _isRunning = false);
    } else {
      setState(() {
        if (_phase == 'ready') _phase = 'work';
        _startTimer();
      });
    }
  }

  void _tick() {
    if (_secondsLeft > 1) {
      setState(() => _secondsLeft--);
      return;
    }
    HapticFeedback.heavyImpact();
    SystemSound.play(SystemSoundType.click);

    if (_phase == 'work') {
      if (_currentRep < _ex.reps) {
        setState(() {
          _phase = 'repRest';
          _secondsLeft = 3;
        });
      } else {
        _completeCurrentSet();
      }
    } else if (_phase == 'repRest') {
      setState(() {
        _currentRep++;
        _phase = 'work';
        _secondsLeft = _ex.holdSeconds;
      });
    } else if (_phase == 'setRest') {
      setState(() {
        _currentSet++;
        _currentRep = 1;
        _phase = 'work';
        if (_ex.holdSeconds > 0) {
          _secondsLeft = _ex.holdSeconds;
        } else {
          _secondsLeft = 0;
          _timer?.cancel();
          _isRunning = false;
        }
      });
    }
  }

  void _completeCurrentSet() {
    if (_currentSet < _ex.sets) {
      if (_ex.restSeconds > 0) {
        setState(() {
          _phase = 'setRest';
          _secondsLeft = _ex.restSeconds;
          _startTimer();
        });
      } else {
        setState(() {
          _currentSet++;
          _currentRep = 1;
          _phase = 'work';
          _secondsLeft = _ex.holdSeconds;
        });
      }
    } else {
      _completedIds.add(_ex.id);
      if (_exIndex < widget.exercises.length - 1) {
        _loadExercise(_exIndex + 1);
      } else {
        _timer?.cancel();
        setState(() {
          _isRunning = false;
          _phase = 'done';
        });
      }
    }
  }

  void _finishSession() {
    _timer?.cancel();
    final mins = DateTime.now().difference(_startedAt).inMinutes;
    Navigator.pop(
      context,
      WorkoutLog(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        dateIso: todayIso(),
        durationMinutes: mins < 1 ? 1 : mins,
        completedExercises: _completedIds.length,
        totalExercises: widget.exercises.length,
        note: '',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final phaseLabel = switch (_phase) {
      'ready' => 'HAZIRLAN',
      'work' => _ex.holdSeconds > 0 ? 'TUT / ÇALIŞ' : 'TEKRARLARI YAP',
      'repRest' => 'GEVŞE (SONRAKİ TEKRAR)',
      'setRest' => 'SET DİNLENMESİ',
      'done' => 'SEANS TAMAMLANDI!',
      _ => '',
    };

    final phaseColor = switch (_phase) {
      'work' => const Color(0xFF14B8A6),
      'setRest' || 'repRest' => const Color(0xFFF59E0B),
      'done' => const Color(0xFF22C55E),
      _ => const Color(0xFF38BDF8),
    };

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F172A),
        title: Text('Hareket ${_exIndex + 1} / ${widget.exercises.length}'),
        actions: [
          TextButton(
            onPressed: _finishSession,
            child: const Text('Bitir & Kaydet'),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            LinearProgressIndicator(
              value: (_exIndex + (_phase == 'done' ? 1 : 0)) / widget.exercises.length,
              minHeight: 8,
              borderRadius: BorderRadius.circular(8),
            ),
            const SizedBox(height: 20),
            Text(_ex.category, style: const TextStyle(color: Color(0xFF2DD4BF), fontSize: 13)),
            const SizedBox(height: 6),
            Text(
              _ex.name,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              'Set $_currentSet / ${_ex.sets}   •   Tekrar $_currentRep / ${_ex.reps}',
              style: const TextStyle(fontSize: 16, color: Color(0xFFCBD5E1)),
            ),
            const SizedBox(height: 24),
            Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF1E293B),
                border: Border.all(color: phaseColor, width: 6),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    phaseLabel,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: phaseColor),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _phase == 'done'
                        ? '✓'
                        : (_ex.holdSeconds == 0 && _phase == 'work' ? '${_ex.reps}x' : '${_secondsLeft}s'),
                    style: const TextStyle(fontSize: 52, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text(
                _ex.notes.isEmpty ? 'Ağrısız ve kontrollü aralıkta uygula.' : _ex.notes,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 14, color: Color(0xFFCBD5E1)),
              ),
            ),
            const Spacer(),
            if (_phase == 'done')
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: _finishSession,
                  icon: const Icon(Icons.check_circle),
                  label: const Text('Seansı Kaydet ve Ağrı Puanla'),
                ),
              )
            else ...[
              SizedBox(
                width: double.infinity,
                height: 52,
                child: FilledButton.icon(
                  onPressed: _togglePlay,
                  icon: Icon(
                    _ex.holdSeconds == 0 && _phase == 'work'
                        ? Icons.check
                        : (_isRunning ? Icons.pause : Icons.play_arrow),
                  ),
                  label: Text(
                    _ex.holdSeconds == 0 && _phase == 'work'
                        ? 'Seti Tamamladım'
                        : (_isRunning ? 'Duraklat' : 'Başlat'),
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  OutlinedButton.icon(
                    onPressed: _exIndex > 0 ? () => _loadExercise(_exIndex - 1) : null,
                    icon: const Icon(Icons.skip_previous),
                    label: const Text('Önceki'),
                  ),
                  TextButton(
                    onPressed: _completeCurrentSet,
                    child: const Text('Seti Geç'),
                  ),
                  OutlinedButton.icon(
                    onPressed: _exIndex < widget.exercises.length - 1
                        ? () {
                            _completedIds.add(_ex.id);
                            _loadExercise(_exIndex + 1);
                          }
                        : null,
                    icon: const Icon(Icons.skip_next),
                    label: const Text('Sonraki'),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ===================== 3. SEKME: SAAT & SAGLIK (v1.1 HAZIR) =====================

class WatchTab extends StatelessWidget {
  final AppData data;
  final VoidCallback onChanged;

  const WatchTab({super.key, required this.data, required this.onChanged});

  void _openAddMetricDialog(BuildContext context) {
    final stepsCtrl = TextEditingController();
    final hrCtrl = TextEditingController();
    final sleepCtrl = TextEditingController();
    final spo2Ctrl = TextEditingController();
    final stressCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1E293B),
        title: const Text('Günlük Saat Verisi Ekle'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: stepsCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Adım Sayısı (ör. 6500)')),
              TextField(controller: hrCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Dinlenme Nabzı (bpm)')),
              TextField(controller: sleepCtrl, keyboardType: const TextInputType.numberWithOptions(decimal: true), decoration: const InputDecoration(labelText: 'Uyku Süresi (saat, ör. 7.5)')),
              TextField(controller: spo2Ctrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'SpO2 (%)')),
              TextField(controller: stressCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Stres Skoru (0-100)')),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('İptal')),
          FilledButton(
            onPressed: () {
              final today = todayIso();
              data.watchMetrics.removeWhere((m) => m.dateIso == today);
              data.watchMetrics.insert(
                0,
                WatchMetric(
                  dateIso: today,
                  steps: int.tryParse(stepsCtrl.text),
                  restingHr: int.tryParse(hrCtrl.text),
                  sleepHours: double.tryParse(sleepCtrl.text.replaceAll(',', '.')),
                  spo2: int.tryParse(spo2Ctrl.text),
                  stress: int.tryParse(stressCtrl.text),
                ),
              );
              onChanged();
              Navigator.pop(ctx);
            },
            child: const Text('Kaydet'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF1E293B),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFF59E0B)),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.watch, color: Color(0xFFF59E0B)),
                  SizedBox(width: 8),
                  Text('Xiaomi Smart Band 11 — v1.1 Hazır', style: TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
              SizedBox(height: 8),
              Text(
                'Saat eline ulaştığında v1.1 güncellemesiyle Mi Fitness → Android Health Connect bağlantısını tek dokunuşla açacağız. Şimdilik istersen manuel veri girerek AI rapor çıktısını test edebilirsin.',
                style: TextStyle(fontSize: 13, color: Color(0xFFCBD5E1)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        FilledButton.icon(
          onPressed: () => _openAddMetricDialog(context),
          icon: const Icon(Icons.add),
          label: const Text('Bugün İçin Manuel Saat Verisi Gir'),
        ),
        const SizedBox(height: 16),
        const Text('Kayıtlı Günlük Metrikler', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        if (data.watchMetrics.isEmpty)
          const Text('Henüz saat verisi eklenmedi.', style: TextStyle(color: Color(0xFF94A3B8)))
        else
          ...data.watchMetrics.map((m) => Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(m.dateIso, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF2DD4BF))),
                    const SizedBox(height: 4),
                    Text(
                      'Adım: ${m.steps ?? "-"}  •  Nabız: ${m.restingHr ?? "-"} bpm  •  Uyku: ${m.sleepHours ?? "-"} sa  •  SpO2: ${m.spo2 ?? "-"}%  •  Stres: ${m.stress ?? "-"}',
                      style: const TextStyle(fontSize: 13),
                    ),
                  ],
                ),
              )),
      ],
    );
  }
}

// ===================== 4. SEKME: AI RAPOR (.md) & YEDEK (.json) =====================

class ReportTab extends StatefulWidget {
  final AppData data;
  final ValueChanged<AppData> onRestore;

  const ReportTab({super.key, required this.data, required this.onRestore});

  @override
  State<ReportTab> createState() => _ReportTabState();
}

class _ReportTabState extends State<ReportTab> {
  int _days = 7;

  bool _inRange(String iso) {
    if (_days == 0) return true;
    final dt = DateTime.tryParse(iso);
    if (dt == null) return false;
    final cut = DateTime.now().subtract(Duration(days: _days));
    return !dt.isBefore(DateTime(cut.year, cut.month, cut.day));
  }

  String _avgStr(Iterable<num> nums) {
    if (nums.isEmpty) return '-';
    return (nums.reduce((a, b) => a + b) / nums.length).toStringAsFixed(1);
  }

  String _buildMarkdown() {
    final pains = widget.data.painLogs.where((e) => _inRange(e.dateIso)).toList();
    final workouts = widget.data.workoutLogs.where((e) => _inRange(e.dateIso)).toList();
    final watches = widget.data.watchMetrics.where((e) => _inRange(e.dateIso)).toList();
    final breaks = widget.data.postureBreaks.entries.where((e) => _inRange(e.key)).toList();
    final totalBreaks = breaks.fold<int>(0, (sum, e) => sum + e.value);

    final sb = StringBuffer();
    sb.writeln('# Kişisel Omurga & Sağlık Raporu');
    sb.writeln('- **Oluşturma Tarihi:** ${todayIso()}');
    sb.writeln('- **Dönem:** ${_days == 0 ? "Tüm Zamanlar" : "Son $_days Gün"}');
    sb.writeln('- **Tamamlanan 30 Dk Seans:** ${workouts.length}');
    sb.writeln('- **Toplam Gün İçi Duruş Molası:** $totalBreaks');
    sb.writeln();

    sb.writeln('## Ağrı & Oturma Özeti');
    if (pains.isEmpty) {
      sb.writeln('_Bu dönemde ağrı kaydı yok._');
    } else {
      sb.writeln('- **Ort. Boyun:** ${_avgStr(pains.map((e) => e.neck))} / 10');
      sb.writeln('- **Ort. Sırt:** ${_avgStr(pains.map((e) => e.upperBack))} / 10');
      sb.writeln('- **Ort. Bel:** ${_avgStr(pains.map((e) => e.lowerBack))} / 10');
      sb.writeln('- **Ort. Diz:** ${_avgStr(pains.map((e) => e.knee))} / 10');
      sb.writeln('- **Ort. Oturma:** ${_avgStr(pains.map((e) => e.sittingHours))} saat/gün');
      sb.writeln();
      sb.writeln('| Tarih | Zaman | Boyun | Sırt | Bel | Diz | Oturma(s) | Not |');
      sb.writeln('| :--- | :--- | :---: | :---: | :---: | :---: | :---: | :--- |');
      for (final p in pains) {
        sb.writeln('| ${p.dateIso} | ${p.timeOfDay} | ${p.neck} | ${p.upperBack} | ${p.lowerBack} | ${p.knee} | ${p.sittingHours.toStringAsFixed(1)} | ${p.note} |');
      }
    }

    sb.writeln();
    sb.writeln('## Egzersiz Geçmişi');
    if (workouts.isEmpty) {
      sb.writeln('_Bu dönemde egzersiz kaydı yok._');
    } else {
      for (final w in workouts) {
        sb.writeln('- **${w.dateIso}:** ${w.durationMinutes} dk (${w.completedExercises}/${w.totalExercises} hareket)');
      }
    }

    sb.writeln();
    sb.writeln('## Akıllı Saat Verileri (Xiaomi Smart Band 11)');
    if (watches.isEmpty) {
      sb.writeln('_Henüz saat verisi girilmedi._');
    } else {
      sb.writeln('| Tarih | Adım | Nabız | Uyku(s) | SpO2 | Stres |');
      sb.writeln('| :--- | :---: | :---: | :---: | :---: | :---: |');
      for (final m in watches) {
        sb.writeln('| ${m.dateIso} | ${m.steps ?? "-"} | ${m.restingHr ?? "-"} | ${m.sleepHours ?? "-"} | ${m.spo2 ?? "-"} | ${m.stress ?? "-"} |');
      }
    }

    sb.writeln();
    sb.writeln('## Aktif Egzersiz Programım');
    for (final ex in widget.data.exercises) {
      sb.writeln('- **${ex.name}** (${ex.category}): ${ex.sets}x${ex.reps}${ex.holdSeconds > 0 ? " (${ex.holdSeconds}sn tut)" : ""}');
    }
    return sb.toString();
  }

  Future<void> _shareFile(String filename, String content) async {
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/$filename');
    await file.writeAsString(content);
    await Share.shareXFiles([XFile(file.path)], text: 'Kişisel Sağlık Raporu');
  }

  void _openRestoreDialog() {
    final ctrl = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1E293B),
        title: const Text('JSON Yedeğini Geri Yükle'),
        content: TextField(
          controller: ctrl,
          maxLines: 8,
          decoration: const InputDecoration(
            hintText: 'Daha önce kopyaladığın JSON yedeğini buraya yapıştır...',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('İptal')),
          FilledButton(
            onPressed: () {
              try {
                final parsed = AppData.fromJson(Map<String, dynamic>.from(jsonDecode(ctrl.text) as Map));
                widget.onRestore(parsed);
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Yedek başarıyla geri yüklendi!')),
                );
              } catch (_) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Geçersiz JSON formatı.')),
                );
              }
            },
            child: const Text('Yükle'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final md = _buildMarkdown();
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Rapor Dönemi Seç', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: [7, 14, 30, 0].map((d) {
            return ChoiceChip(
              label: Text(d == 0 ? 'Tümü' : 'Son $d Gün'),
              selected: _days == d,
              onSelected: (_) => setState(() => _days = d),
            );
          }).toList(),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: FilledButton.icon(
                onPressed: () => _shareFile('omurga_ai_rapor_${todayIso()}.md', md),
                icon: const Icon(Icons.share),
                label: const Text('.md Paylaş'),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: md));
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('AI raporu panoya kopyalandı!')),
                  );
                },
                icon: const Icon(Icons.copy),
                label: const Text('Kopyala'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFF1E293B),
            borderRadius: BorderRadius.circular(12),
          ),
          child: SelectableText(
            md,
            style: const TextStyle(fontFamily: 'monospace', fontSize: 12, color: Color(0xFFCBD5E1)),
          ),
        ),
        const SizedBox(height: 20),
        const Text('Veri Yedeği (v1.1 Güncellemesi İçin)', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () {
                  final j = const JsonEncoder.withIndent('  ').convert(widget.data.toJson());
                  _shareFile('omurga_yedek_${todayIso()}.json', j);
                },
                icon: const Icon(Icons.backup),
                label: const Text('JSON Yedekle'),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: _openRestoreDialog,
                icon: const Icon(Icons.restore_page),
                label: const Text('Geri Yükle'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
