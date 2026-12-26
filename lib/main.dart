import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: MatchListPage());
  }
}

class MatchListPage extends StatefulWidget {
  const MatchListPage({super.key});

  @override
  State<MatchListPage> createState() => _MatchListPageState();
}

class _MatchListPageState extends State<MatchListPage> {
  final matches = [
    MatchResult('アッシュ・ルル', 6, -25),
    MatchResult('ジャックス', 1, 40),
    MatchResult('反逆者', 2, 35),
    MatchResult('ファスト８', 3, 35),
    MatchResult('ヴェイン', 1, 40),
  ];

  final compositionController = TextEditingController();
  final placementController = TextEditingController();
  final lpController = TextEditingController();

  double get averagePlacement {
    if (matches.isEmpty) {
      return 0;
    }

    int total = 0;
    for (final match in matches) {
      total += match.placement;
    }
    return total / matches.length;
  }

  int get totalLp {
    int total = 0;
    for (final match in matches) {
      total += match.lpChange;
    }
    return total;
  }

  double get top4Rate {
    if (matches.isEmpty) {
      return 0;
    }

    int top4Count = 0;
    for (final match in matches) {
      if (match.placement <= 4) {
        top4Count++;
      }
    }
    return top4Count / matches.length * 100;
  }

  @override
  void initState() {
    super.initState();
    loadMatches();
  }

  Future<void> loadMatches() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString('matches');

    if (saved == null) {
      await saveMatches();
      return;
    }

    final decoded = jsonDecode(saved) as List;
    setState(() {
      matches
        ..clear()
        ..addAll(
          decoded.map(
            (item) => MatchResult.fromJson(item as Map<String, dynamic>),
          ),
        );
    });
  }

  Future<void> saveMatches() async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(matches.map((m) => m.toJson()).toList());
    await prefs.setString('matches', encoded);
  }

  void addMatch() {
    final composition = compositionController.text.trim();
    final placement = int.tryParse(placementController.text);
    final lpChange = int.tryParse(lpController.text);

    if (composition.isEmpty || placement == null || lpChange == null) {
      return;
    }

    setState(() {
      matches.add(MatchResult(composition, placement, lpChange));
    });
    saveMatches();

    compositionController.clear();
    placementController.clear();
    lpController.clear();
  }

  @override
  void dispose() {
    compositionController.dispose();
    placementController.dispose();
    lpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('TFT戦績')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text(
                  '平均順位 ${averagePlacement.toStringAsFixed(1)}位　Top4率 ${top4Rate.toStringAsFixed(1)}%　LP合計 $totalLp',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: compositionController,
                  decoration: const InputDecoration(labelText: '構成名'),
                ),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: placementController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(labelText: '順位'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        controller: lpController,
                        keyboardType: const TextInputType.numberWithOptions(
                          signed: true,
                        ),
                        decoration: const InputDecoration(labelText: 'LP増減'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ElevatedButton(onPressed: addMatch, child: const Text('試合を追加')),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: matches.length,
              itemBuilder: (context, index) {
                final match = matches[index];
                return ListTile(
                  leading: CircleAvatar(child: Text('${match.placement}')),
                  title: Text(match.composition),
                  subtitle: Text('${match.placement}位'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('LP ${match.lpChange}'),
                      IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () {
                          setState(() {
                            matches.removeAt(index);
                          });
                          saveMatches();
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class MatchResult {
  String composition;
  int placement;
  int lpChange;

  MatchResult(this.composition, this.placement, this.lpChange);

  Map<String, dynamic> toJson() {
    return {
      'composition': composition,
      'placement': placement,
      'lpChange': lpChange,
    };
  }

  factory MatchResult.fromJson(Map<String, dynamic> json) {
    return MatchResult(
      json['composition'] as String,
      json['placement'] as int,
      json['lpChange'] as int,
    );
  }
}
